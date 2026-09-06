# Development

## Prerequisites

- Crystal >= 1.20.2
- `shards` (bundled with Crystal)

## Setup

```bash
git clone https://github.com/dsisnero/openapi_cr.git
cd openapi_cr
make install   # shards install
```

## Quality Gates

```bash
make format    # crystal tool format src spec
make lint      # format check and ameba production-source linting
make test      # crystal spec
make build     # release CLI; rebuilt only when source/dependencies change
```

All gates must pass before committing. The `make test` target runs the full suite.

## Code Structure

See [architecture.md](architecture.md) for the pipeline and directory layout.

## Porting Workflow

1. **Understand upstream** — Read the relevant upstream kiota source in `vendor/kiota/`
2. **Write RED spec** — Port upstream tests as failing Crystal specs
3. **Implement GREEN** — Port the behavior, preserving semantics exactly
4. **Verify** — Run `make test` to confirm no regressions
5. **Repeat** — Continue until all related upstream tests pass

## Generating Examples

```bash
# Regenerate all example clients
make examples

# Regenerate a specific server
make examples SERVER=msgraph
make examples SERVER=github
make examples SERVER=petstore

# Builds generator in --release mode for speed
```

The `openapi_examples` repo at `../openapi_examples` is updated with generated clients.
For a bounded client that is fast to compile and suitable for a focused smoke
test, invoke the CLI with `-i '/path#METHOD'`. Keep an example program outside
the generated output so regeneration does not overwrite it.

## Microsoft Graph Smoke Tests

The companion `msgraph_messages` example is generated from `GET /me/messages`.
It uses `Me::Messages.get_query_parameters`, asks for `$top=50`, `$count=true`,
and prints `@odata.count` before printing at most 50 messages. `$top` is a page
size request, not a guarantee that Graph returns exactly that number. See
[generated clients](generated-clients.md#odata-query-parameters-and-counts) and
[authentication](authentication.md#microsoft-graph-device-code-login).

## Release

1. Update `CHANGELOG.md`
2. Bump `version` in `shard.yml`
3. Run `make test`
4. Commit and tag: `git tag -a vX.Y.Z -m "vX.Y.Z"`
