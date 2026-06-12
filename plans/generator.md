# Crystal Code Generator Plan

## Overview

Template-based Crystal code generator that produces the Kiota-style fluent request builder API from CodeDOM AST. Uses the hybrid approach: writer classes for structural traversal + ECR templates for content generation.

### Design Principles

1. **No blocking** — every HTTP call spawns a fiber and returns `Channel(T)` (Concurrent ML / Go-channel style). Method is named `send`, async underneath.
2. **SOLID** — single-responsibility writers, dependency inversion via interfaces, open for extension
3. **Crystal stdlib** — `JSON::Serializable`, `HTTP::Client`, `Channel`, fiber-based concurrency
4. **Pluggable HTTP** — generated code depends only on `RequestAdapter` protocol; users provide implementation
5. **Full Kiota parity** — authentication, serialization, error mappings, paging, middleware, backing store, multipart, batch, observability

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

## Runtime Types — Core Abstractions (shipped with generated code)

### 1. RequestInfo — immutable request descriptor

```crystal
struct RequestInfo
  property http_method : String
  property url_template : String
  property path_parameters : Hash(String, String)
  property query_parameters : Hash(String, String)?
  property headers : Hash(String, String)?
  property body : Bytes?
  property options : Array(RequestOption)
end

struct RequestOption
  property key : String
  property value : String
end
```

### 2. RequestAdapter protocol

```crystal
module RequestAdapter
  abstract def send(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings = {} of String => T.class) : Channel(T) forall T
  abstract def send_collection(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings = {} of String => T.class) : Channel(Array(T)) forall T
  abstract def send_no_content(request_info : RequestInfo, error_mappings : ErrorMappings = {} of String => T.class) : Channel(Nil) forall T
  abstract def send_primitive(request_info : RequestInfo, primitive_type : String, error_mappings : ErrorMappings = {} of String => T.class) : Channel(Bool | Int32 | Int64 | Float64 | String | Bytes | Nil)
  abstract def send_stream(request_info : RequestInfo, error_mappings : ErrorMappings = {} of String => T.class) : Channel(IO) forall T
  abstract def serialization_writer_factory : SerializationWriterFactory
  abstract def parse_node_factory : ParseNodeFactory
  abstract def base_url : String
  abstract def base_url=(value : String)
  abstract def enable_backing_store(backing_store : BackingStore)
end
```

### 3. AuthenticationProvider protocol

```crystal
module AuthenticationProvider
  abstract def authenticate_request(request_info : RequestInfo, additional_auth_context : Hash(String, String) = {} of String => String)
end

# Built-in implementations
class AnonymousAuthenticationProvider
  include AuthenticationProvider
  def authenticate_request(request_info : RequestInfo, additional_auth_context : Hash(String, String) = {} of String => String)
  end
end

class ApiKeyAuthenticationProvider
  include AuthenticationProvider
  def initialize(@api_key : String, @header_name : String = "Authorization", @prefix : String = "Bearer")
  end

  def authenticate_request(request_info : RequestInfo, additional_auth_context : Hash(String, String) = {} of String => String)
    headers = request_info.headers ||= {} of String => String
    headers[@header_name] = "#{@prefix} #{@api_key}"
  end
end
```

### 4. SerializationWriter protocol

```crystal
module SerializationWriter
  abstract def write_string_value(key : String, value : String?)
  abstract def write_bool_value(key : String, value : Bool?)
  abstract def write_int32_value(key : String, value : Int32?)
  abstract def write_int64_value(key : String, value : Int64?)
  abstract def write_float32_value(key : String, value : Float32?)
  abstract def write_float64_value(key : String, value : Float64?)
  abstract def write_time_value(key : String, value : Time?)
  abstract def write_uuid_value(key : String, value : String?)
  abstract def write_byte_array_value(key : String, value : Bytes?)
  abstract def write_object_value(key : String, value : Parsable?)
  abstract def write_collection_of_object_values(key : String, values : Array(Parsable))
  abstract def write_collection_of_primitive_values(key : String, values : Array(String | Int32 | Int64 | Float64 | Bool))
  abstract def write_any_value(key : String, value : JSON::Any?)
  abstract def content : Bytes
  abstract def close
end

# SerializationWriterFactory
module SerializationWriterFactory
  abstract def get_serialization_writer(content_type : String) : SerializationWriter
end
```

### 5. ParseNode protocol

```crystal
module ParseNode
  abstract def get_string_value : String?
  abstract def get_bool_value : Bool?
  abstract def get_int32_value : Int32?
  abstract def get_int64_value : Int64?
  abstract def get_float32_value : Float32?
  abstract def get_float64_value : Float64?
  abstract def get_time_value : Time?
  abstract def get_uuid_value : String?
  abstract def get_byte_array_value : Bytes?
  abstract def get_object_value(type : T.class) : T forall T
  abstract def get_collection_of_object_values(type : T.class) : Array(T) forall T
  abstract def get_collection_of_primitive_values(primitive_type : String) : Array(String | Int32 | Int64 | Float64 | Bool)
  abstract def get_child_node(key : String) : ParseNode
end

# ParseNodeFactory
module ParseNodeFactory
  abstract def get_parse_node(content_type : String, content : Bytes) : ParseNode
end
```

### 6. Parsable protocol

```crystal
module Parsable
  abstract def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))
  abstract def serialize(writer : SerializationWriter)
end
```

### 7. ErrorMappings

```crystal
# Maps HTTP status code patterns to error class types
# e.g.: {"4XX" => ApiError, "5XX" => ServerError, "401" => UnauthorizedError}
alias ErrorMappings = Hash(String, T.class) forall T
```

### 8. RequestConfiguration

```crystal
struct RequestConfiguration
  property headers : Hash(String, String)?
  property query_parameters : Parsable?
  property options : Array(RequestOption)?
end
```

### 9. BackingStore — change-tracking key-value store

```crystal
module BackingStore
  abstract def get(key : String) : T? forall T
  abstract def set(key : String, value : T) : Nil forall T
  abstract def enumerate_keys : Array(String)
  abstract def subscribe(callback : Proc(String, T, T, Nil)) : String forall T
  abstract def unsubscribe(subscription_id : String)
  abstract def changed_values : Hash(String, JSON::Any)
  abstract def return_only_changed_values? : Bool
  abstract def return_only_changed_values=(value : Bool)
  abstract def initialization_completed? : Bool
  abstract def initialization_completed=(value : Bool)
end
```

### 10. AdditionalDataHolder

```crystal
module AdditionalDataHolder
  abstract def additional_data : Hash(String, JSON::Any)
  abstract def additional_data=(value : Hash(String, JSON::Any))
end
```

### 11. Paging support

```crystal
struct PageLinkInfo
  property request_info : RequestInfo
  property item_name : String
  property next_link_name : String
end

module PagingService
  abstract def get_paged_data(page_link : PageLinkInfo, all : Bool = false) : Channel(Array(Parsable))
end
```

### 12. Middleware — Request Pipeline Interceptors

```crystal
# Middleware wraps RequestAdapter and intercepts send/send_collection/etc.
# Allows: auth, retry, logging, telemetry, caching — composable pipeline
module RequestMiddleware
  include RequestAdapter

  abstract def next_adapter : RequestAdapter

  macro inherited
    forward_missing_to @next_adapter
  end
end

# Retry handler middleware
class RetryHandler
  include RequestMiddleware

  def initialize(@next_adapter : RequestAdapter, @max_retries : Int32 = 3, @delay : Time::Span = 1.second)
  end

  private def retry_with_backoff(attempt : Int32, &)
    yield
  rescue ex : IO::TimeoutError | Socket::ConnectError
    if attempt < @max_retries
      sleep(@delay * (2 ** attempt))
      retry_with_backoff(attempt + 1) { yield }
    else
      raise ex
    end
  end
end

# Auth middleware — injects authentication headers
class AuthenticationMiddleware
  include RequestMiddleware

  def initialize(@next_adapter : RequestAdapter, @auth_provider : AuthenticationProvider)
  end

  private def authenticate(request_info : RequestInfo)
    @auth_provider.authenticate_request(request_info)
    request_info
  end
end

# Telemetry middleware — OpenTelemetry spans
class TelemetryMiddleware
  include RequestMiddleware

  def initialize(@next_adapter : RequestAdapter)
  end

  private def with_span(method : String, request_info : RequestInfo, &)
    # span = OpenTelemetry.tracer.start_span("http.#{method.downcase}")
    # yield
    # span.finish
    yield
  end
end
```

### 13. Model with BackingStore + AdditionalDataHolder

```crystal
class User
  include Parsable
  include AdditionalDataHolder

  property id : String?
  property name : String?
  property age : Int32?

  @additional_data : Hash(String, JSON::Any) = {} of String => JSON::Any

  def additional_data : Hash(String, JSON::Any)
    @additional_data
  end

  def additional_data=(value : Hash(String, JSON::Any))
    @additional_data = value
  end

  def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))
    {
      "id"   => ->(node : ParseNode) { @id = node.get_string_value },
      "name" => ->(node : ParseNode) { @name = node.get_string_value },
      "age"  => ->(node : ParseNode) { @age = node.get_int32_value },
    }
  end

  def serialize(writer : SerializationWriter)
    writer.write_string_value("id", @id)
    writer.write_string_value("name", @name)
    writer.write_int32_value("age", @age)
    writer.write_any_value("additionalData", JSON::Any.new(@additional_data.to_json))
  end
end
```

### 14. StdlibRequestAdapter — default implementation

```crystal
class StdlibRequestAdapter
  include RequestAdapter

  @client : HTTP::Client

  def initialize(base_url : String, @auth_provider : AuthenticationProvider? = nil)
    uri = URI.parse(base_url)
    @client = HTTP::Client.new(uri.host.not_nil!, uri.port || 80, tls: uri.type == "https")
    @base_url = base_url
  end

  def send(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings = {} of String => T.class) : Channel(T) forall T
    channel = Channel(T).new(1)
    spawn do
      authenticate(request_info)
      response = execute(request_info)
      if response.success?
        content_type = response.headers["Content-Type"]?.to_s
        parse_node = @parse_node_factory.get_parse_node(content_type, response.body.to_slice)
        value = parse_node.get_object_value(type)
        channel.send(value)
      elsif (error_type = resolve_error(response.status_code, error_mappings))
        error_node = @parse_node_factory.get_parse_node("application/json", response.body.to_slice)
        channel.send(error_node.get_object_value(error_type).as(T))
      else
        channel.close
      end
    rescue ex
      channel.close
    end
    channel
  end

  # ... send_collection, send_no_content, send_primitive, send_stream similarly

  private def execute(request_info : RequestInfo) : HTTP::Client::Response
    url = resolve_url(request_info)
    @client.exec(request_info.http_method, url, headers: request_info.headers.not_nil!, body: request_info.body)
  end

  private def resolve_url(request_info : RequestInfo) : String
    url = request_info.url_template
    request_info.path_parameters.each { |k, v| url = url.gsub("{#{k}}", URI.encode(v)) }
    url
  end

  private def authenticate(request_info : RequestInfo)
    @auth_provider.try(&.authenticate_request(request_info))
  end

  private def resolve_error(status_code : Int32, error_mappings : ErrorMappings) : T.class? forall T
    code_str = status_code.to_s
    error_mappings.each do |pattern, type|
      return type if pattern == code_str
      return type if pattern.ends_with?("XX") && code_str[0] == pattern[0]
    end
    nil
  end
end
```

## Generated Output Format

### Request Builder (`users/users_request_builder.cr`)
```crystal
class UsersRequestBuilder
  getter path_parameters : Hash(String, String)

  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end

  # Fluent indexer — returns sub-builder
  def [](id : String) : ItemRequestBuilder
    ItemRequestBuilder.new(@path_parameters.merge({"id" => id}), @request_adapter)
  end

  # Returns Channel(T) — never blocks caller
  def get(request_configuration : RequestConfiguration? = nil) : Channel(User)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, User, error_mappings)
  end

  # POST — creates a resource
  def post(body : CreateUserRequest, request_configuration : RequestConfiguration? = nil) : Channel(User)
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, User, error_mappings)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    RequestInfo.new(
      http_method: "GET",
      url_template: "{+baseurl}/users",
      path_parameters: @path_parameters
    )
  end

  private def error_mappings
    {
      "4XX" => ApiError,
      "5XX" => ApiError,
      "403" => ForbiddenError,
    }
  end
end
```

### Model Class with Parsable (`models/user.cr`)
```crystal
class User
  include Parsable
  include AdditionalDataHolder

  property id : String?
  property name : String?
  property email : String?

  @additional_data : Hash(String, JSON::Any) = {} of String => JSON::Any

  def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))
    {
      "id"    => ->(n : ParseNode) { @id = n.get_string_value },
      "name"  => ->(n : ParseNode) { @name = n.get_string_value },
      "email" => ->(n : ParseNode) { @email = n.get_string_value },
    }
  end

  def serialize(writer : SerializationWriter)
    writer.write_string_value("id", @id)
    writer.write_string_value("name", @name)
    writer.write_string_value("email", @email)
    writer.write_any_value("additionalData", JSON::Any.new(@additional_data.to_s))
  end
end
```

### API Client (`api_client.cr`)
```crystal
class ApiClient
  getter users : UsersRequestBuilder

  def initialize(@request_adapter : RequestAdapter)
    @users = UsersRequestBuilder.new({} of String => String, @request_adapter)
  end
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
- `AnonymousAuthenticationProvider` and `ApiKeyAuthenticationProvider` both satisfy `AuthenticationProvider`

### Interface Segregation
- `RequestAdapter` — `send`/`send_collection`/`send_no_content`/`send_primitive`/`send_stream`
- `AuthenticationProvider` — `authenticate_request` only
- `SerializationWriter` — type-specific write methods
- `ParseNode` — type-specific get methods
- `Parsable` — `serialize` + `get_field_deserializers`
- `BackingStore` — key-value change tracking
- `AdditionalDataHolder` — extra properties

### Dependency Inversion
- Generated code depends on `RequestAdapter` (abstract protocol), not on `HTTP::Client` (concrete)
- `StdlibRequestAdapter` is the default implementation of the protocol
- Users swap implementations at construction time via dependency injection

## Files to Create

### Phase 1: Writer Infrastructure (3 files)

| # | File | Description | Done |
|---|---|---|---|
| 1 | `src/openapi_cr/codegen/language_writer.cr` | Indentation, text output, block start/close | [x] |
| 2 | `src/openapi_cr/codegen/code_renderer.cr` | Traverses CodeDOM tree, dispatches to writers | [x] |
| 3 | `src/openapi_cr/codegen/conventions.cr` | Type mappings: `integer`→`Int32`, `string`→`String` | [x] |

### Phase 2: Element Writers (5 files)

| # | File | Description | Done |
|---|---|---|---|
| 4 | `src/openapi_cr/codegen/writers/class_writer.cr` | Full class: declaration + properties + methods + end | [ ] |
| 5 | `src/openapi_cr/codegen/writers/method_writer.cr` | `def name(param : Type) : Channel(T)` | [ ] |
| 6 | `src/openapi_cr/codegen/writers/property_writer.cr` | `property name : Type` or navigation property | [ ] |
| 7 | `src/openapi_cr/codegen/writers/enum_writer.cr` | `enum Name` with options | [ ] |
| 8 | `src/openapi_cr/codegen/writers/constructor_writer.cr` | `def initialize(@ivar : Type)` | [ ] |

### Phase 3: ECR Templates (5 files)

| # | File | Description | Done |
|---|---|---|---|
| 9 | `src/openapi_cr/codegen/templates/model.ecr` | Model class with `Parsable`, `AdditionalDataHolder`, field deserializers | [ ] |
| 10 | `src/openapi_cr/codegen/templates/request_builder.ecr` | Request builder: url_template, indexer `[]`, request info methods | [ ] |
| 11 | `src/openapi_cr/codegen/templates/executor_method.ecr` | `get`/`post` — returns `Channel(T)`, calls `@request_adapter.send(...)` | [ ] |
| 12 | `src/openapi_cr/codegen/templates/enum.ecr` | Crystal enum definition | [ ] |
| 13 | `src/openapi_cr/codegen/templates/api_client.ecr` | Root client: wires all top-level request builders | [ ] |

### Phase 4: Runtime Types — Abstractions (9 files)

| # | File | Description | Done |
|---|---|---|---|
| 14 | `src/openapi_cr/http/request_adapter.cr` | `RequestAdapter` protocol — `send`, `send_collection`, etc. | [ ] |
| 15 | `src/openapi_cr/http/request_info.cr` | `RequestInfo` struct, `RequestOption`, `RequestConfiguration` | [ ] |
| 16 | `src/openapi_cr/http/auth_provider.cr` | `AuthenticationProvider`, `AnonymousAuthProvider`, `ApiKeyAuthProvider` | [ ] |
| 17 | `src/openapi_cr/http/serialization.cr` | `SerializationWriter`, `ParseNode`, factories | [ ] |
| 18 | `src/openapi_cr/http/parsable.cr` | `Parsable`, `AdditionalDataHolder` | [ ] |
| 19 | `src/openapi_cr/http/backing_store.cr` | `BackingStore` protocol | [ ] |
| 20 | `src/openapi_cr/http/middleware.cr` | `RequestMiddleware`, `RetryHandler`, `AuthMiddleware`, `TelemetryMiddleware` | [ ] |
| 21 | `src/openapi_cr/http/stdlib_adapter.cr` | `StdlibRequestAdapter` — `HTTP::Client` + `spawn` + error mapping | [ ] |
| 22 | `src/openapi_cr/http/paging.cr` | `PageLinkInfo`, `PagingService` | [ ] |

### Phase 5: Integration (1 file)

| # | File | Description | Done |
|---|---|---|---|
| 23 | `spec/codegen/integration_spec.cr` | End-to-end: builder → writer → `crystal build --no-codegen` on output | [ ] |

## Implementation Order

Each phase follows red-green TDD: write spec → RED → implement → GREEN → refactor → commit.

### Milestone 1: Writer Infrastructure
- [ ] `src/openapi_cr/codegen/language_writer.cr` — indentation, block start/close
  - [ ] `LanguageWriter` class with `indent_level`, `output : IO`
  - [ ] `def line(text : String)` with indent prefix
  - [ ] `def start_block(opener : String = "")` — writes opener, increments indent
  - [ ] `def close_block(closer : String = "end")` — decrements indent, writes closer
- [ ] `src/openapi_cr/codegen/conventions.cr` — type mappings
  - [ ] `CrystalConventions` module with `type_for(code_type) : String`
  - [ ] Map: string→String, integer→Int32, int64→Int64, number→Float64, boolean→Bool, binary→Bytes, date-time→Time, void→Nil
- [ ] `src/openapi_cr/codegen/code_renderer.cr` — tree traversal skeleton
  - [ ] `CodeRenderer` class with `render_namespace(ns, root_path)`
  - [ ] `PathSegmenter` reuse from existing `src/openapi_cr/path_segmenters/`
- [ ] `spec/codegen/language_writer_spec.cr` — RED → GREEN
  - [ ] Empty class writes correctly
  - [ ] Indentation is correct after start_block/close_block calls

### Milestone 2: Property + Method + Constructor Writers
- [ ] `src/openapi_cr/codegen/writers/property_writer.cr` — property declarations
  - [ ] `PropertyWriter.write(language_writer, code_property)` method
  - [ ] `property name : Type` for regular properties
  - [ ] `getter name : Type?` for optional properties
  - [ ] `property name : RequestBuilder` for navigational properties
- [ ] `src/openapi_cr/codegen/writers/method_writer.cr` — method signatures
  - [ ] `MethodWriter.write(language_writer, code_method)` method
  - [ ] `def name(param : Type) : Channel(T)` return type
  - [ ] Multi-parameter signatures
  - [ ] Access modifier prefix (private def)
- [ ] `src/openapi_cr/codegen/writers/constructor_writer.cr` — initialize methods
  - [ ] `ConstructorWriter.write(language_writer, constructor_params)`
  - [ ] `def initialize(@param : Type)` ivar capture
  - [ ] Multi-param constructors with default values
- [ ] `spec/codegen/writer_spec.cr` — RED → GREEN
  - [ ] Property with type annotation writes correctly
  - [ ] Method with Channel(T) return writes correctly
  - [ ] Constructor with ivar capture writes correctly

### Milestone 3: Class + Enum Writers + Runtime Abstractions
- [ ] `src/openapi_cr/codegen/writers/class_writer.cr` — full class
  - [ ] Class declaration with optional superclass
  - [ ] `include` statements (Parsable, AdditionalDataHolder)
  - [ ] Composite: delegates to PropertyWriter + MethodWriter + ConstructorWriter
  - [ ] `end` block close
- [ ] `src/openapi_cr/codegen/writers/enum_writer.cr` — enum definition
  - [ ] `enum Name` header
  - [ ] Option values indented
  - [ ] `end` block close
- [ ] Runtime abstractions (Phase 4 files, all protocol modules):
  - [ ] `RequestInfo` struct with all fields
  - [ ] `RequestAdapter` module with abstract `send`, `send_collection`, `send_no_content`, `send_primitive`, `send_stream`
  - [ ] `AuthenticationProvider` module
  - [ ] `SerializationWriter` module (13 write_* methods)
  - [ ] `ParseNode` module (14 get_* methods)
  - [ ] `Parsable` module (`get_field_deserializers`, `serialize`)
  - [ ] `AdditionalDataHolder` module
  - [ ] `ErrorMappings` alias
  - [ ] `RequestConfiguration` struct
  - [ ] `AnonymousAuthenticationProvider`, `ApiKeyAuthenticationProvider`
- [ ] `src/openapi_cr/codegen/templates/model.ecr` — model class template
  - [ ] ECR template: class declaration, includes, properties, field_deserializers, serialize
  - [ ] Rendered output must compile with `crystal build --no-codegen`
- [ ] `spec/codegen/class_enum_spec.cr` — RED → GREEN
  - [ ] Model class with Parsable renders correctly
  - [ ] Enum with 3 options renders correctly
  - [ ] Rendered Crystal code compiles

### Milestone 4: Request Builder + Non-blocking HTTP + Middleware
- [ ] `src/openapi_cr/codegen/templates/request_builder.ecr` — request builder template
  - [ ] Constructor with `@request_adapter : RequestAdapter`, `@path_parameters`
  - [ ] `def [](param : String) : ChildBuilder` indexer
  - [ ] Navigation properties (getters returning sub-builders)
  - [ ] Private `to_*_request_information` methods
  - [ ] Private `error_mappings` method
- [ ] `src/openapi_cr/codegen/templates/executor_method.ecr` — operation methods
  - [ ] `def get(config)` with `Channel(T)` return
  - [ ] `def post(body, config)` with `Channel(T)` return
  - [ ] Calls `@request_adapter.send(request_info, T, error_mappings)`
- [ ] `src/openapi_cr/codegen/templates/api_client.ecr` — root client
  - [ ] Constructor taking `@request_adapter`
  - [ ] Instantiates all top-level request builders
- [ ] Runtime middleware + adapter:
  - [ ] `RequestMiddleware` module with `next_adapter`
  - [ ] `RetryHandler` — exponential backoff
  - [ ] `AuthenticationMiddleware` — injects auth headers
  - [ ] `TelemetryMiddleware` — OpenTelemetry spans (stub)
  - [ ] `StdlibRequestAdapter` — full `HTTP::Client` + `spawn` + error resolution
  - [ ] `BackingStore` module
  - [ ] `PagingService` module, `PageLinkInfo` struct
- [ ] `spec/codegen/request_builder_spec.cr` — RED → GREEN
  - [ ] Request builder with indexer renders correctly
  - [ ] Get method with Channel(User) return renders correctly
  - [ ] API client wires all builders
  - [ ] Rendered output compiles with `crystal build --no-codegen`

### Milestone 5: End-to-End Integration
- [ ] `CodeRenderer` full pipeline
  - [ ] `render_namespace(ns, root_path)` — iterates classes/enums/etc.
  - [ ] `render_class(klass, writer)` — orchestrates sub-writers
  - [ ] `render_to_files(ns, output_dir)` — writes each class to a `.cr` file
  - [ ] Handles nested namespaces (creates subdirectories)
- [ ] `spec/codegen/integration_spec.cr` — full pipeline test
  - [ ] Parse minimal OpenAPI JSON (paths + components/schemas)
  - [ ] Build CodeDOM via `KiotaBuilder.create_source_model`
  - [ ] Render to temp directory via `CodeRenderer.render_to_files`
  - [ ] Verify `crystal build --no-codegen ./tmp/api_client.cr` passes
  - [ ] Verify output contains expected patterns: `Channel(T)`, `@request_adapter.send`, `RequestAdapter`
- [ ] Runtime integration test:
  - [ ] Mock `RequestAdapter` that sends via `Channel`
  - [ ] Call generated `get` method on request builder
  - [ ] Verify request info matches API description
  - [ ] Verify response flows through `Channel.receive`

## Concurrency Model Summary

| Concern | Crystal Approach |
|---|---|
| HTTP call | `spawn { ... }` — non-blocking fiber |
| Response conveyance | `Channel(T)` — single-value channel |
| Concurrent requests | `spawn { channel.send(client.exec(...)) }` per request |
| Multiplexing | `select` over multiple channels |
| No blocking | Zero `HTTP::Client` calls on caller fiber |
| Method name | `send` (async underneath) |
| Error propagation | Channel closed on error or sent error type via `error_mappings` |

## Abstractions Checklist (vs Kiota)

| # | Kiota (Go) | Crystal | Source of Truth | Done |
|---|---|---|---|---|
| 1 | `RequestAdapter` interface (18 methods) | `RequestAdapter` module (7 methods) | `microsoft/kiota-abstractions-go` | [ ] |
| 2 | `AuthenticationProvider` interface (1 method) | `AuthenticationProvider` module (1 method) | same | [ ] |
| 3 | `SerializationWriter` interface (13 methods) | `SerializationWriter` module (13 methods) | same | [ ] |
| 4 | `ParseNode` interface (14 methods) | `ParseNode` module (14 methods) | same | [ ] |
| 5 | `Parsable` interface (2 methods) | `Parsable` module (2 methods) | same | [ ] |
| 6 | `RequestInformation` struct | `RequestInfo` struct | same | [ ] |
| 7 | `ErrorMappings` type alias | `ErrorMappings` alias | same | [ ] |
| 8 | `RequestConfiguration` (query params + headers) | `RequestConfiguration` struct | same | [ ] |
| 9 | `BackingStore` interface (8 methods) | `BackingStore` module (7 methods) | same | [ ] |
| 10 | `AdditionalDataHolder` interface | `AdditionalDataHolder` module | same | [ ] |
| 11 | `PagingService` class | `PagingService` module | same | [ ] |
| 12 | `RequestOption` struct | `RequestOption` struct | same | [ ] |
| 13 | Middleware (implicit via HTTP client) | `RequestMiddleware` + composable middleware | Crystal-native | [ ] |
| 14 | `TelemetryMiddleware` (OpenTelemetry) | `TelemetryMiddleware` | Crystal-native | [ ] |

## Test Strategy

### Unit Tests (per writer)
- [ ] `spec/codegen/language_writer_spec.cr` — indentation + block management
- [ ] `spec/codegen/writer_spec.cr` — property, method, constructor writers
- [ ] `spec/codegen/class_enum_spec.cr` — class + enum writers
- [ ] `spec/codegen/request_builder_spec.cr` — request builder + API client templates
- Input: constructed CodeDOM element
- Output: Crystal source string
- Verify: exact pattern matching for key constructs

### Integration Tests
- [ ] `spec/codegen/integration_spec.cr` — full pipeline
- Input: minimal OpenAPI JSON
- Pipeline: parse → build CodeDOM → render to files
- Verify: `crystal build --no-codegen` on output directory passes (validates Crystal syntax)
- Verify: output files contain expected request builder patterns (`Channel(T)` return, `@request_adapter.send(...)`, indexer `[]`)

### Runtime Tests
- [ ] `spec/http/stdlib_adapter_spec.cr` — `StdlibRequestAdapter` with mock server
- [ ] `spec/http/middleware_spec.cr` — middleware pipeline
- Construct a mock `RequestAdapter` that responds via `Channel`
- Call generated controller methods (`get`, `post`)
- Verify: HTTP request info matches API description
- Verify: response flows correctly through `Channel`+`Fiber.yield`+`select`

## Quality Gates
- `crystal tool format --check src spec`
- `ameba src spec`
- `crystal spec`
- Generated output compiles: `crystal build --no-codegen ./output/api_client.cr`

## Dependencies

**Runtime (no external shards):**
- Crystal stdlib: `JSON::Serializable`, `HTTP::Client`, `Channel`, `Fiber`
- Abstractions — handwritten (~300 lines total across 7 protocol files)

**Codegen (no external shards):**
- ECR (Crystal stdlib) for templates
- Existing CodeDOM types (already implemented)

## Status

| Milestone | Files | Status | Progress |
|---|---|---|---|
| 1. Writer Infrastructure | 3 source + 2 specs | **completed** | [x] [x] [x] [x] [x] |
| 2. Property + Method Writers | 3 source + 1 spec | not started | [ ] [ ] [ ] [ ] |
| 3. Class + Enum Writers + Runtime Types | 10 source + 1 spec | not started | [ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ] |
| 4. Request Builder + Middleware | 6 source + 1 spec | not started | [ ] [ ] [ ] [ ] [ ] [ ] [ ] |
| 5. End-to-End Integration | 1 spec | not started | [ ] |

**Overall**: 0/23 files created, 0/5 milestones complete

| Category | Count | Done |
|---|---|---|
| Source files (codegen) | 8 | 0 |
| Source files (runtime) | 9 | 0 |
| ECR templates | 5 | 0 |
| Spec files | 5 | 0 |
| **Total** | **27** | **0** |

Last updated: 2026-06-12
