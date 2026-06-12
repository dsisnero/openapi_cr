# Crystal Code Generator Plan

## Overview

Template-based Crystal code generator that produces the Kiota-style fluent request builder API from CodeDOM AST. Uses the hybrid approach: writer classes for structural traversal + ECR templates for content generation.

### Design Principles

1. **No blocking** — every HTTP call spawns a fiber and returns `Channel(T)` (Concurrent ML / Go-channel style). Method is named `send`, but async underneath.
2. **SOLID** — single-responsibility writers, dependency inversion via interfaces, open for extension
3. **Crystal stdlib** — `JSON::Serializable`, `HTTP::Client`, `Channel`, fiber-based concurrency
4. **Pluggable HTTP** — generated code depends only on `RequestAdapter` protocol; users provide implementation

## Architecture

```
CodeDOM AST (CodeNamespace, CodeClass, CodeMethod, etc.)
     │
     ▼
CodeRenderer ── traverses namespace tree per element
     │
     │  for each element:
     ▼
WriterRegistry ── dispatches to writer per CodeDOM type
     │
     ├── ClassWriter ──────────── ECR template for class structure
     ├── MethodWriter ────────── ECR template for method signatures
     ├── PropertyWriter ──────── ECR template for property declarations
     ├── EnumWriter ──────────── ECR template for enum definitions
     ├── ConstructorWriter ───── ECR template for constructors
     ├── IndexerWriter ───────── ECR template for `[]` indexer
     ├── RequestBuilderWriter ── ECR template for fluent builder
     └── ModelWriter ─────────── ECR template for domain models
           │
           ▼
        LanguageWriter ── indentation, block management, write to file
           │
           ▼
        PathSegmenter ── compute output path (namespace → directory)
```

## HTTP Adapter Model (Non-blocking, Channel-based)

### Core Protocol (generated once, not per-API)

`send` is the method name — it returns `Channel(T)` immediately, never blocking.
The caller uses `channel.receive` to await the result, or `select` for multiplexing.

```crystal
# RequestInfo — immutable request description
struct RequestInfo
  getter http_method : String
  getter url_template : String
  getter path_parameters : Hash(String, String)
  getter query_parameters : Hash(String, String)?
  getter headers : Hash(String, String)?
  getter body : Bytes?
end

# RequestAdapter — the ONLY dependency injected into generated code
# send returns Channel(T) — never blocks caller, async underneath via spawn/fibers
module RequestAdapter
  abstract def send(request_info : RequestInfo, type : T.class) : Channel(T) forall T
  abstract def send_collection(request_info : RequestInfo, type : T.class) : Channel(Array(T)) forall T
  abstract def send_no_content(request_info : RequestInfo) : Channel(Nil)
  abstract def serialization_writer_factory : SerializationWriterFactory
  abstract def parse_node_factory : ParseNodeFactory
end

# StdlibRequestAdapter — ships with the generator, uses HTTP::Client + spawn
class StdlibRequestAdapter
  include RequestAdapter

  @client : HTTP::Client

  def initialize(base_url : String, headers : Hash(String, String) = {} of String => String)
    uri = URI.parse(base_url)
    @client = HTTP::Client.new(uri.host.not_nil!, uri.port || 80, tls: uri.scheme == "https")
    @client.before_request { |req| headers.each { |k, v| req.headers[k] = v } }
  end

  # Returns Channel(T) immediately — spawns fiber internally, never blocks caller
  def send(request_info : RequestInfo, type : T.class) : Channel(T) forall T
    channel = Channel(T).new(1)
    spawn do
      response = execute(request_info)
      if response.success?
        parsed = JSON.parse(response.body)
        channel.send(type.from_json(parsed.to_json))
      end
    rescue ex
      channel.close
    end
    channel
  end

  def send_collection(request_info : RequestInfo, type : T.class) : Channel(Array(T)) forall T
    channel = Channel(Array(T)).new(1)
    spawn do
      response = execute(request_info)
      if response.success?
        items = Array(type).from_json(response.body)
        channel.send(items)
      end
    rescue ex
      channel.close
    end
    channel
  end

  def send_no_content(request_info : RequestInfo) : Channel(Nil)
    channel = Channel(Nil).new(1)
    spawn do
      execute(request_info)
      channel.send(nil)
    rescue ex
      channel.close
    end
    channel
  end

  private def execute(request_info : RequestInfo) : HTTP::Client::Response
    url = request_info.url_template
    request_info.path_parameters.each { |k, v| url = url.sub("{#{k}}", v) }
    @client.exec(request_info.http_method, url, headers: request_info.headers, body: request_info.body)
  end
end
```

### Usage Pattern (generated code callers)

```crystal
# Simple: await a single request
user = client.users["42"].get.channel.receive
puts user.name

# Concurrent: fire multiple, gather results
user_channel = client.users["42"].get
posts_channel = client.users["42"].posts.get

user = user_channel.receive
posts = posts_channel.receive

# Multiplex (Concurrent ML select-style)
select
when user = users_channel.receive
  puts "got user: #{user}"
when posts = posts_channel.receive
  puts "got posts: #{posts.size}"
end
```

## Generated Output Format

### Model Class (`models/user.cr`)
```crystal
class User
  include JSON::Serializable

  property id : String?
  property name : String?
  property age : Int32?
end
```

### Request Builder (`users/users_request_builder.cr`)
```crystal
class UsersRequestBuilder
  getter path_parameters : Hash(String, String)

  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end

  # Fluent indexer — returns sub-builder
  def [](id : String) : ItemRequestBuilder
    ItemRequestBuilder.new(
      @path_parameters.merge({"id" => id}),
      @request_adapter
    )
  end

  # Returns Channel(T) — never blocks caller
  def get(request_configuration : RequestConfiguration? = nil) : Channel(User)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, User)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    RequestInfo.new(
      http_method: "GET",
      url_template: "{+baseurl}/users",
      path_parameters: @path_parameters
    )
  end
end
```

### API Client (`api_client.cr`)
```crystal
class ApiClient
  getter users : UsersRequestBuilder

  def initialize(@request_adapter : RequestAdapter)
    @users = UsersRequestBuilder.new(
      {} of String => String,
      @request_adapter
    )
  end
end
```

### Enum (`models/status.cr`)
```crystal
enum Status
  Active
  Inactive
  Suspended
end
```

## Key Types

### CrystalConventions

Maps CodeDOM types to Crystal types:

| CodeDOM Type | Crystal Type |
|---|---|
| `string` | `String` |
| `integer`, `int32` | `Int32` |
| `int64` | `Int64` |
| `number`, `float`, `double` | `Float64` |
| `boolean` | `Bool` |
| `binary` | `Bytes` |
| `date-time`, `date` | `Time` |
| `void` | `Nil` |
| `object` | `JSON::Any` |
| `array` | `Array(T)` |

### LanguageWriter

```
property indent_level : Int32
property output : IO

def line(text : String)
def start_block(opener : String = "")
def close_block(closer : String = "end")
def write_element(element : CodeElement)
```

### CodeRenderer

```
def render_namespace(ns : CodeNamespace, root_path : String)
def render_class(klass : CodeClass, writer : LanguageWriter)
def render_method(method : CodeMethod, writer : LanguageWriter)
def render_property(prop : CodeProperty, writer : LanguageWriter)
```

## SOLID Design

### Single Responsibility
- Each writer class handles exactly ONE CodeDOM type
- `RequestAdapter` protocol is solely for HTTP/Serialization
- `Conventions` maps types, knows nothing about file structure

### Open/Closed
- New HTTP libraries: implement `RequestAdapter`, don't touch generated code
- New serialization formats: implement `SerializationWriterFactory`/`ParseNodeFactory`
- New code generation targets: add writer, don't modify existing writers

### Liskov Substitution
- `StdlibRequestAdapter` (Crystal stdlib) and `CurlRequestAdapter` (shard) both implement `RequestAdapter`
- Generated code works identically regardless of which implementation is injected

### Interface Segregation
- `RequestAdapter` — small, focused on `send`/`send_collection`/`send_no_content`
- `SerializationWriterFactory` — serialization only
- `ParseNodeFactory` — deserialization only

### Dependency Inversion
- Generated code depends on `RequestAdapter` (abstract protocol), not on `HTTP::Client` (concrete)
- `StdlibRequestAdapter` is the default implementation of the protocol
- Users swap implementations at construction time via dependency injection

## Files to Create

### Phase 1: Writer Infrastructure (3 files)

| # | File | Description |
|---|---|---|
| 1 | `src/openapi_cr/codegen/language_writer.cr` | Indentation, text output, block start/close |
| 2 | `src/openapi_cr/codegen/code_renderer.cr` | Traverses CodeDOM tree, dispatches to writers |
| 3 | `src/openapi_cr/codegen/conventions.cr` | Type mappings: `integer`→`Int32`, `string`→`String` |

### Phase 2: Element Writers (5 files)

| # | File | Description |
|---|---|---|
| 4 | `src/openapi_cr/codegen/writers/class_writer.cr` | Full class: declaration + properties + methods + end |
| 5 | `src/openapi_cr/codegen/writers/method_writer.cr` | `def name(param : Type) : Channel(T)` |
| 6 | `src/openapi_cr/codegen/writers/property_writer.cr` | `property name : Type` or navigation property |
| 7 | `src/openapi_cr/codegen/writers/enum_writer.cr` | `enum Name` with options |
| 8 | `src/openapi_cr/codegen/writers/constructor_writer.cr` | `def initialize(@ivar : Type)` |

### Phase 3: ECR Templates (5 files)

| # | File | Description |
|---|---|---|
| 9 | `src/openapi_cr/codegen/templates/model.ecr` | Model class: `include JSON::Serializable`, properties |
| 10 | `src/openapi_cr/codegen/templates/request_builder.ecr` | Request builder: url_template, navigational properties, indexer `[]` |
| 11 | `src/openapi_cr/codegen/templates/executor_method.ecr` | `Get`/`Post` — returns `Channel(T)`, calls `@request_adapter.send(...)` |
| 12 | `src/openapi_cr/codegen/templates/enum.ecr` | Crystal enum definition |
| 13 | `src/openapi_cr/codegen/templates/api_client.ecr` | Root client: wires all top-level request builders |

### Phase 4: Runtime Types (4 files — shipped with generated code)

| # | File | Description |
|---|---|---|
| 14 | `src/openapi_cr/http/request_adapter.cr` | `RequestAdapter` protocol — `send`, `send_collection`, `send_no_content` |
| 15 | `src/openapi_cr/http/request_info.cr` | `RequestInfo` struct — immutable request descriptor |
| 16 | `src/openapi_cr/http/stdlib_adapter.cr` | `StdlibRequestAdapter` — default impl using `HTTP::Client` + `spawn` |
| 17 | `src/openapi_cr/http/serialization.cr` | `SerializationWriterFactory`, `ParseNodeFactory` protocols |

### Phase 5: Integration (1 file)

| # | File | Description |
|---|---|---|
| 18 | `spec/codegen/integration_spec.cr` | End-to-end: builder → writer → `crystal build --no-codegen` on output |

## Implementation Order

Each phase follows red-green TDD: write spec → RED → implement → GREEN → refactor → commit.

### Milestone 1: Writer Infrastructure
- [ ] `LanguageWriter` with indentation, block management
- [ ] `CrystalConventions` type mapping
- [ ] Spec: write an empty class to string buffer, verify output

### Milestone 2: Property + Method + Constructor Writers
- [ ] `PropertyWriter` — `property name : Type`, `getter name : Type?`
- [ ] `MethodWriter` — `def get(...) : Channel(User)` signatures
- [ ] `ConstructorWriter` — `def initialize(@ivar : Type)` ivar capture pattern
- [ ] Spec: write class with properties, methods, and constructor to string buffer

### Milestone 3: Class + Enum Writers + Runtime Types
- [ ] `ClassWriter` — declaration, includes/inheritance, composite from sub-writers
- [ ] `EnumWriter` — `enum Name` with options
- [ ] `CodeRenderer` — namespace traversal, per-element file output
- [ ] `RequestAdapter` protocol, `RequestInfo` struct
- [ ] Model class template (`JSON::Serializable`, nullable properties)
- [ ] Spec: render model class + enum to string, verify Crystal compiles

### Milestone 4: Request Builder + Non-blocking HTTP
- [ ] Request builder template: navigational properties, indexer `[]`
- [ ] Executor method template: returns `Channel(T)`, calls `@request_adapter.send(...)`
- [ ] `StdlibRequestAdapter` using `HTTP::Client` + `spawn`
- [ ] Spec: render request builder to string, verify pattern matches

### Milestone 5: End-to-End Integration
- [ ] API client template — root class wiring
- [ ] `CodeRenderer` full pipeline: namespace → file per class → filesystem
- [ ] Integration spec: parse OpenAPI → build CodeDOM → render files → `crystal build --no-codegen` passes
- [ ] Integration spec: runtime unit test with mock `RequestAdapter` sends/receives via `Channel`

## Concurrency Model Summary

| Concern | Crystal Approach |
|---|---|
| HTTP call | `spawn { ... }` — non-blocking fiber |
| Response conveyance | `Channel(T)` — single-value channel |
| Concurrent requests | `spawn { channel.send(client.exec(...)) }` per request |
| Multiplexing | `select` over multiple channels |
| No blocking | Zero `HTTP::Client` calls on caller fiber |
| Method name | `send` (async underneath) |

## Test Strategy

### Unit Tests (per writer)
- Input: constructed CodeDOM element
- Output: Crystal source string
- Verify: exact pattern matching for key constructs

### Integration Tests
- Input: minimal OpenAPI JSON
- Pipeline: parse → build CodeDOM → render to files
- Verify: `crystal build --no-codegen` on output directory passes (validates Crystal syntax)
- Verify: output files contain expected request builder patterns (`Channel(T)` return, `@request_adapter.send(...)`, indexer `[]`)

### Runtime Tests
- Construct a mock `RequestAdapter` that responds via `Channel`
- Call generated controller methods (`get`, `post`)
- Verify: HTTP request info matches API description
- Verify: response flows correctly through `Channel`

## Quality Gates
- `crystal tool format --check src spec`
- `ameba src spec`
- `crystal spec`
- Generated output compiles: `crystal build --no-codegen ./output/api_client.cr`

## Dependencies

**Runtime (no external shards):**
- Crystal stdlib: `JSON::Serializable`, `HTTP::Client`, `Channel`, `Fiber`
- `RequestAdapter` protocol — hand-written (~20 lines)

**Codegen (no external shards):**
- ECR (Crystal stdlib) for templates
- Existing CodeDOM types (already implemented)

## Status

| Milestone | Status |
|---|---|
| 1. Writer Infrastructure | not started |
| 2. Property + Method Writers | not started |
| 3. Class + Enum Writers + Runtime Types | not started |
| 4. Request Builder + Non-blocking HTTP | not started |
| 5. End-to-End Integration | not started |

Last updated: 2026-06-12
