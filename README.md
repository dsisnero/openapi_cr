# openapi_cr

Crystal port of https://github.com/microsoft/kiota — OpenAPI parser, resource
grouping, and pre-codegen AST for Crystal code generation from OpenAPI
descriptions.

**Upstream source of truth:** [microsoft/kiota](https://github.com/microsoft/kiota) pinned at `v1.32.2` (vendor/kiota)

## Upstream README Highlights

This project ports the core Kiota builder engine:
- **OpenAPI model** — Crystal-native OpenAPI types (no external NuGet dependency)
- **URL tree / resource grouping** — `OpenApiUrlTreeNode` port for path-to-namespace mapping
- **CodeDOM AST** — Pre-codegen abstract syntax tree (CodeNamespace, CodeClass, CodeMethod, etc.)

The upstream README is available in `vendor/kiota/README.md` (submodule).

## Installation

```yaml
dependencies:
  openapi_cr:
    github: dsisnero/openapi_cr
```

## Usage

TODO

## Development

```bash
make install   # install dependencies
make format    # crystal tool format
make lint      # ameba + format check
make test      # crystal spec
make build     # shards build
```

## Contributing

1. Fork it (<https://github.com/dsisnero/openapi_cr/fork>)
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

## Contributors

- [Dominic Sisneros](https://github.com/dsisnero) - creator and maintainer

## License

MIT
