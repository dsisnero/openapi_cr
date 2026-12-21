# openapi_cr

Crystal OpenAPI parser, resource grouper, pre-codegen CodeDOM AST, and Crystal
client generator from OpenAPI descriptions.

**Version:** 0.2.0 | **Crystal:** >= 1.20.2

## What It Does

1. **Parses** OpenAPI 3.x / Swagger 2.0 specs (JSON/YAML) into a native Crystal model
2. **Builds** a URL tree (`OpenApiUrlTreeNode`) mapping API paths to resource namespaces
3. **Generates** a pre-codegen AST (CodeNamespace, CodeClass, CodeMethod, CodeProperty, CodeType, etc.)
4. **Renders** Crystal API clients matching kiota's fluent builder pattern

## Installation

```yaml
dependencies:
  openapi:
    github: dsisnero/openapi_cr
```

## CLI Usage

```bash
# Build the generator
make build

# Generate a Crystal client
./bin/openapi generate -d spec.yaml -o ./out --client-name ApiClient --models-name Models
```

## Library Usage

```crystal
require "openapi"
require "openapi/http/stdlib_adapter"
require "openapi/http/auth_provider"

token = ENV["TOKEN"]
auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = StdlibRequestAdapter.new("https://api.example.com", auth_provider: auth)

# Raw HTTP
ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/users",
  path_parameters: {"baseurl" => "https://api.example.com"})
ri.add_header("Accept", "application/json")

channel = adapter.send(ri, String)
body = channel.receive?
puts body if body
```

## Examples

Local runnable scripts under `examples/`:

- **create_contacts.cr** — creates a Microsoft Graph personal contact
- **list_contacts.cr** — lists Microsoft Graph personal contacts
- **drive_example.cr** — reads the signed-in user's OneDrive via the stdlib adapter
- **drive_fluent.cr** — OneDrive example using a small fluent wrapper

Generated clients and standalone example projects are maintained in the sibling
`../openapi_examples` checkout: `azure/`, `github/`, `petstore/`, `msgraph/`,
`msgraph_photo/`, `msgraph_messages/`, and the union fixtures under `src/`.
Verify all supported projects with `make example-projects`.

## Documentation

- [Resuming work](docs/resuming.md) — new-session handoff and plan-based resume checklist
- [Architecture](docs/architecture.md) — parser-to-generated-client pipeline and runtime design
- [Generated clients](docs/generated-clients.md) — fluent request builders, typed query parameters, OData, and paging
- [Authentication](docs/authentication.md) — bearer tokens, GitHub PATs, and Microsoft Graph device-code login
- [Development](docs/development.md) — setup, upstream notes, quality gates, generation, and release workflow
- [Testing](docs/testing.md) — test layout and red-green-refactor workflow
- [Coding guidelines](docs/coding-guidelines.md) — Crystal and Kiota-port conventions
- [PR workflow](docs/pr-workflow.md) — review and commit checklist

## Development

```bash
make install   # shards install
make format    # format Crystal source and specs
make lint      # format check and production-source linting
make test      # crystal spec
make build     # build the release CLI
make examples  # regenerate openapi_examples clients
make clean     # remove .crystal-cache, bin, and ./temp/*
```

## Architecture

- **`src/openapi/`** — HTTP layer: request adapter, auth providers, serialization
- **`src/openapi/http/`** — StdlibRequestAdapter, RequestInfo, authentication, middleware
- **`src/openapi_generator/`** — Kiota builder port: model creation, URL tree, refiners
- **`src/openapi_generator/code_dom/`** — Pre-codegen AST types
- **`src/openapi_generator/codegen/`** — Crystal code writers and renderers
- **`src/serde/`** — Serialization/deserialization framework (Serde::Auto)

## License

MIT
