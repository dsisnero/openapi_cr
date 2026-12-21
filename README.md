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

### Build and run the sibling examples repository

`openapi_examples` is a separate Crystal shard checked out next to this repo at
`../openapi_examples`. It depends on this checkout through a path dependency in
its `shard.yml`, so keep the sibling layout:

```text
<parent>/
├── openapi_cr/
└── openapi_examples/
```

Build this library and its CLI once, then install and build the examples:

```sh
# In openapi_cr (this repo)
make install
make build

# In ../openapi_examples
cd ../openapi_examples
shards install          # links ../openapi_cr into lib/openapi
shards build            # builds bin/openapi_examples

# Run the root Microsoft Graph example
./bin/openapi_examples <token>
MS_GRAPH_TOKEN=<token> ./bin/openapi_examples
# Or from source
MS_GRAPH_TOKEN=<token> crystal run src/openapi_examples.cr
```

Root spec from `../openapi_examples`:

```sh
crystal spec
```

Example projects in `../openapi_examples` (build from the
`openapi_examples` root after `shards install`; run `mkdir -p bin` once if you
did not run `shards build` above):

```sh
# Azure ARM CLI with secure login, projects, and capabilities
make -C azure build
./azure/bin/azure --help
make -C azure test

# Generated clients and local examples
crystal build github/src/git_hub.cr -o bin/github_client
crystal build github/examples/github_example.cr -o bin/github_example
crystal build github/examples/gh_auth.cr -o bin/gh_auth
crystal build petstore/src/pet_store.cr -o bin/petstore
crystal build msgraph/src/ms_graph.cr -o bin/msgraph
crystal build msgraph_photo/src/main.cr -o bin/msgraph_photo
crystal build msgraph_messages/src/main.cr -o bin/msgraph_messages
```

See [`../openapi_examples/README.md`](../openapi_examples/README.md) for the
project-by-project build/run instructions and token requirements, including the
Azure example's `azure/README.md`. The Azure ARM CLI uses the generated
`AzureResources` client from the official Azure Resource Manager OpenAPI schema
downloaded into `azure/openapi/specification/` with the `openapi download`
CLI; refresh it with `make -C azure update-schema` and regenerate the client
with `make -C azure generate`.

### Verify and regenerate examples from this repo

```sh
# Compile every supported example project (including Azure, Graph, GitHub,
# Petstore, union fixtures, and local examples/*.cr) without modifying
# ../openapi_examples
make example-projects                  # all supported projects
PROJECT=azure make example-projects    # one project
PROJECT=local make example-projects    # local examples/*.cr + examples/msgraph/client
PROJECT=root make example-projects     # openapi_examples root entrypoint + spec

# Generate and compile bounded Graph/GitHub/Petstore clients in temp/
make example-corpus

# Regenerate clients in ../openapi_examples/<project>/src using this worktree
make examples                          # msgraph, github, petstore
make examples SERVER=petstore          # one server
```

### Local runnable scripts

These scripts live in this repo's `examples/` and compile directly with
`crystal run` (they require a Microsoft Graph token in `MSGRAPH_TOKEN`). They
use the generated `LocalGraphClient` in `examples/msgraph/local_client/`,
generated from the bounded Microsoft Graph schema
`examples/msgraph/local_examples.json`:

- **create_contacts.cr** — creates a Microsoft Graph personal contact
- **list_contacts.cr** — lists Microsoft Graph personal contacts
- **drive_example.cr** — reads the signed-in user's OneDrive
- **drive_fluent.cr** — OneDrive example using generated fluent builders

```sh
MSGRAPH_TOKEN=<token> crystal run examples/drive_example.cr
MSGRAPH_TOKEN=<token> crystal run examples/drive_fluent.cr
MSGRAPH_TOKEN=<token> crystal run examples/list_contacts.cr
MSGRAPH_TOKEN=<token> crystal run examples/create_contacts.cr
```

Regenerate the local Graph client after changing the bounded schema:

```sh
./bin/openapi generate -d examples/msgraph/local_examples.json \
  -o examples/msgraph/local_client --client-name LocalGraphClient \
  --models-name Models
```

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
