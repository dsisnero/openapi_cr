# Crystal Code Generator Plan

## Overview

Template-based Crystal code generator that produces the Kiota-style fluent request builder API from CodeDOM AST. Uses the hybrid approach: writer classes for structural traversal + ECR templates for content generation.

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
     ├── ClassWriter ─────────── ECR template for class structure
     ├── MethodWriter ───────── ECR template for method signatures
     ├── PropertyWriter ─────── ECR template for property declarations
     ├── EnumWriter ─────────── ECR template for enum definitions
     ├── ConstructorWriter ──── ECR template for constructors
     ├── IndexerWriter ──────── ECR template for `[]` indexer
     └── EndBlockWriter ─────── writes `end` block closers
           │
           ▼
        LanguageWriter ── indentation, block management, write to file
           │
           ▼
        PathSegmenter ── compute output path (namespace → directory)
```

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
| 5 | `src/openapi_cr/codegen/writers/method_writer.cr` | `def name(param : Type) : ReturnType` |
| 6 | `src/openapi_cr/codegen/writers/property_writer.cr` | `property name : Type` or navigation property |
| 7 | `src/openapi_cr/codegen/writers/enum_writer.cr` | `enum Name` with options |
| 8 | `src/openapi_cr/codegen/writers/constructor_writer.cr` | `def initialize(...)` |

### Phase 3: ECR Templates (4 files)

| # | File | Description |
|---|---|---|
| 9 | `src/openapi_cr/codegen/templates/model.ecr` | Model class: `include JSON::Serializable`, properties |
| 10 | `src/openapi_cr/codegen/templates/request_builder.ecr` | Request builder: url_template, navigational properties, indexer |
| 11 | `src/openapi_cr/codegen/templates/executor_method.ecr` | Request executor: `Get`, `Post` methods |
| 12 | `src/openapi_cr/codegen/templates/enum.ecr` | Crystal enum definition |

### Phase 4: Integration (1 file)

| # | File | Description |
|---|---|---|
| 13 | `spec/codegen/integration_spec.cr` | End-to-end: builder → writer → verify Crystal output |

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
  getter request_adapter : RequestAdapter

  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end

  def [](id : String) : ItemRequestBuilder
    ItemRequestBuilder.new(
      @path_parameters.merge({"id" => id}),
      @request_adapter
    )
  end

  def get(request_configuration : RequestConfiguration? = nil) : User
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send_async(request_info, User)
  end

  def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInformation
    request_info = RequestInformation.new
    request_info.http_method = "GET"
    request_info.url_template = "{+baseurl}/users"
    request_info.path_parameters = @path_parameters
    request_info
  end
end
```

### API Client (`api_client.cr`)
```crystal
class ApiClient
  getter users : UsersRequestBuilder

  def initialize(request_adapter : RequestAdapter)
    @users = UsersRequestBuilder.new(
      {} of String => String,
      request_adapter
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

## Implementation Order

Each phase follows red-green TDD: write spec → RED → implement → GREEN → refactor → commit.

### Milestone 1: Writer Infrastructure
- [ ] `LanguageWriter` with indentation, block management
- [ ] `CrystalConventions` type mapping
- [ ] Spec: write a simple class to a string buffer

### Milestone 2: Property + Method Writers
- [ ] `PropertyWriter` - property declarations
- [ ] `MethodWriter` - method signatures with params and return types
- [ ] `ConstructorWriter` - constructor with parameters
- [ ] Spec: write a class with properties and methods to string buffer

### Milestone 3: Class + Enum Writers
- [ ] `ClassWriter` - class declaration, includes, inheritance
- [ ] `EnumWriter` - enum with options
- [ ] `CodeRenderer` - namespace traversal and file writing
- [ ] Model class template
- [ ] Spec: render a model class to file, verify Crystal compiles

### Milestone 4: Request Builder Template
- [ ] Request builder template with navigational properties
- [ ] Indexer (`[]`) for parameterized paths
- [ ] Executor method (`Get`, `Post`) with URL template generation
- [ ] Spec: render a request builder to file, verify Crystal compiles

### Milestone 5: End-to-End Integration
- [ ] `CodeRenderer` weaves together builder → writer pipeline
- [ ] Integration spec: parse OpenAPI → build CodeDOM → render to files → verify Crystal compiles
- [ ] Verify output matches Kiota-style fluent API pattern

## Test Strategy

### Unit Tests (per writer)
- Input: a constructed `CodeClass`/`CodeMethod`/`CodeProperty` from the CodeDOM
- Output: string containing the corresponding Crystal source
- Verify: exact string matching for key patterns

### Integration Tests
- Input: a minimal OpenAPI JSON string
- Process: `OpenApiDocument.from_json` → `KiotaBuilder.create_source_model` → `CodeRenderer.render_namespace`
- Output: Crystal source files written to disk
- Verify: `crystal build --no-codegen` on the output (confirms valid Crystal syntax)

## Quality Gates
- `crystal tool format --check src spec` for all new source files
- `ameba src spec` for all code
- `crystal spec` for all tests
- Generated output must compile with `crystal build --no-codegen`

## ECR Template Example

```ecr
# model.ecr
class <%= klass.name %> < <%= klass.parent_class.try(&.name) || "" %>
  include JSON::Serializable

<% klass.properties.each do |prop| %>
  property <%= prop.name %> : <%= crystal_type(prop.type) %>?
<% end %>
end
```

## Dependencies

The code generator depends on the existing CodeDOM AST types (already implemented):
- `CodeDOM::CodeClass`, `CodeDOM::CodeMethod`, `CodeDOM::CodeProperty`
- `CodeDOM::CodeParameter`, `CodeDOM::CodeEnum`, `CodeDOM::CodeEnumOption`
- `CodeDOM::CodeType`, `CodeDOM::CodeTypeBase`
- `CodeDOM::CodeNamespace`, `CodeDOM::CodeInterface`
- No external shard dependencies (ECR is built into Crystal stdlib)

## Status

| Milestone | Status |
|---|---|
| 1. Writer Infrastructure | not started |
| 2. Property + Method Writers | not started |
| 3. Class + Enum Writers | not started |
| 4. Request Builder Template | not started |
| 5. End-to-End Integration | not started |

Last updated: 2026-06-12
