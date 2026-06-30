# Architecture

## Pipeline

```
OpenAPI Spec (YAML/JSON)
        │
        ▼
┌───────────────────┐
│  OpenApiDocument   │  Native Crystal model (src/openapi_generator/model.cr)
│  JSON::Serializable │
└───────────────────┘
        │
        ▼
┌───────────────────┐
│  OpenApiUrlTreeNode│  URL tree / resource grouping
│  (url_tree_node.cr)│
└───────────────────┘
        │
        ▼
┌───────────────────┐
│   KiotaBuilder     │  Creates CodeDOM AST from OpenAPI model
│   (kiota_builder)  │  - create_uri_space (URL tree)
│                   │  - create_source_model (CodeDOM)
│                   │  - create_models_from_components
│                   │  - create_request_builder_class
└───────────────────┘
        │
        ▼
┌───────────────────┐
│   CrystalRefiner   │  Language-specific CodeDOM transforms
│   (crystal_refiner)│  - rename properties to snake_case
│                   │  - deduplicate error mappings
│                   │  - add query parameter mappers
│                   │  - set type namespaces
└───────────────────┘
        │
        ▼
┌───────────────────┐
│   CodeRenderer     │  Renders CodeDOM → Crystal source files
│   + CodeWriter     │  - class_writer, method_writer, property_writer
│                   │  - require resolution + cycle detection
│                   │  - inheritance-depth sorted insertion
└───────────────────┘
        │
        ▼
   Generated .cr files (src/<server>/)
```

## Directory Layout

```
src/
├── openapi.cr                    # Main entry: requires all submodules
├── openapi/
│   ├── request_aliases.cr        # Convenience aliases for generated code
│   └── http/
│       ├── request_adapter.cr    # Abstract RequestAdapter module
│       ├── stdlib_adapter.cr     # HTTP::Client-based implementation
│       ├── request_info.cr       # HTTP request metadata
│       ├── auth_provider.cr      # Auth: BearerToken, ApiKey, OAuth2
│       ├── api_error.cr          # ApiError < Exception
│       └── success.cr            # Success::NoContent enum
├── openapi_generator/
│   ├── model.cr                  # OpenAPI 3.x data model (JSON::Serializable)
│   ├── url_tree_node.cr          # OpenApiUrlTreeNode
│   ├── kiota_builder.cr          # Main builder: creates CodeDOM from OpenAPI
│   ├── refiners/
│   │   └── crystal_refiner.cr    # Crystal-specific CodeDOM transformations
│   ├── code_dom/                 # Pre-codegen AST
│   │   ├── code_namespace.cr
│   │   ├── code_class.cr
│   │   ├── code_method.cr
│   │   ├── code_property.cr
│   │   ├── code_type.cr
│   │   ├── code_parameter.cr
│   │   └── code_enum.cr
│   ├── codegen/                  # Crystal code writers
│   │   ├── code_renderer.cr      # Renders CodeDOM → files
│   │   ├── conventions.cr        # CrystalConventions type mapping
│   │   └── writers/
│   │       ├── class_writer.cr
│   │       ├── method_writer.cr
│   │       └── property_writer.cr
│   └── extensions/               # OpenAPI schema/URL tree helpers
│       ├── schema_extensions.cr
│       ├── url_tree_node_extensions.cr
│       └── operation_extensions.cr
└── serde/
    ├── derive.cr                 # Serde::Auto macro (JSON/XML/YAML)
    ├── serialize.cr              # Serde::Serialize, Serde::Serializer
    ├── deserialize.cr            # Serde::Deserializer
    └── json_serializer.cr       # JSON::Builder-backed serializer
```

## Key Design Decisions

### Collection Types (`array?` vs `collection?`)
- `CodeTypeCollectionKind::Array` — primitive arrays (e.g., `Array(String)`)
- `CodeTypeCollectionKind::Complex` — object arrays (e.g., `Array(Contact)`)
- Writers use `collection?` (both kinds) for type name resolution, matching upstream kiota's `IsCollection`

### Error Handling
- `send_no_content` returns `Channel(Success)` with `Success::NoContent` as truthy sentinel
- `error_mappings` uses generic `E` type parameter for heterogeneous error types
- `raise_error_from_response` calls `E.from_json` for specific error deserialization

### Paging
- `paging_next_link_property` traverses inherited properties to find `odata_next_link`
- Paging spawns a fiber collecting all pages, sends merged result via fresh channel
- Empty-string nextLink guarded (`!nlink.empty?`)

### Require Resolution
- Post-hoc insertion: files written first, then `insert_requires` scans CodeDOM for type refs
- Complex collections: element types collected as refs (fixed `primitives` check)
- Inheritance-depth sorting: derived classes processed first
- Cycle detection: exact-match require comparison, skips inheritance cycles only

### Serde::Auto
- JSON deserialization via `def initialize(pull : JSON::PullParser)` macro-generated
- JSON serialization via `def to_json(json : JSON::Builder)` — skips nil AND empty arrays
- Multi-line documentation: each line prefixed with `#` comment
