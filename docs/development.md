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
make clean     # remove .crystal-cache, bin, and ./temp/*
```

All gates must pass before committing. The `make test` target runs the full suite.

## Upstream

This repository is a Crystal port of [microsoft/kiota](https://github.com/microsoft/kiota),
covering the OpenAPI parser/reader, resource grouping, pre-codegen CodeDOM AST,
and Crystal-only code generation.

**Upstream behavior is the source of truth.** The upstream source is pinned as a
git submodule at `vendor/kiota` (release `v1.40.0`, commit
`baf6a48ac357dd890745fd6fba110510a4f13a41`). Port behavior first, then express it
with Crystal idioms.

Key upstream locations:

- `vendor/kiota/src/Kiota.Builder/CodeDOM/` — pre-codegen AST
  (`CodeNamespace`, `CodeClass`, `CodeMethod`, `CodeProperty`, `CodeType`, etc.)
- `vendor/kiota/src/Kiota.Builder/Extensions/OpenApiUrlTreeNodeExtensions.cs` —
  URL tree / resource grouping
- `vendor/kiota/src/Kiota.Builder/Extensions/OpenApiSchemaExtensions.cs` —
  schema manipulation
- `vendor/kiota/src/Kiota.Builder/KiotaBuilder.cs` — core pipeline
  (`CreateUriSpace`, `CreateSourceModel`)
- `vendor/kiota/tests/Kiota.Builder.Tests/` — upstream test suite

### Upstream dependency mapping

Kiota (C#) depends on the `Microsoft.OpenApi` NuGet package for the OpenAPI
model and URL tree. In Crystal, these are replaced by:

| C# (Microsoft.OpenApi) | Crystal Replacement |
|---|---|
| `OpenApiDocument` | Native Crystal model (`src/openapi_generator/model.cr`) |
| `OpenApiSchema` | Native Crystal model |
| `OpenApiPathItem` | Native Crystal model |
| `OpenApiOperation` | Native Crystal model |
| `OpenApiUrlTreeNode` | Ported implementation |
| JSON parsing | Crystal stdlib `JSON` |
| YAML parsing | Crystal shard for YAML |

### Scope

Porting scope:

1. OpenAPI parser/reader — load and parse OpenAPI JSON/YAML into a Crystal model
2. Resource grouping — build URL tree from path items, deduplicate, create
   namespace hierarchy
3. CodeDOM AST — the complete pre-codegen abstract syntax tree (`CodeNamespace`,
   `CodeClass`, `CodeMethod`, `CodeProperty`, `CodeType`, `CodeParameter`,
   `CodeEnum`, etc.)
4. Crystal-only — no language-specific refiners or writers beyond what is needed
   for Crystal codegen

**Out of scope:**

- Language-specific refiners/writers for C#, Java, Go, Python, etc.
- HTTP client generation
- VSCode extension
- Plugin/API Manifest support (until needed)

## Code Structure

See [architecture.md](architecture.md) for the pipeline and directory layout.

- `src/` — runtime (`openapi`), generator (`openapi_generator`), and serde
- `spec/` — Crystal specs mirroring upstream behavior
- `examples/` — sample OpenAPI descriptions and example clients
- `docs/` — architecture, generated-client, authentication and contributor guides
- `plans/parity.md` — live parity handoff; detail pages live in `plans/parity/`
- `plans/inventory/*.tsv` — legacy C# parity ledgers for the original `v1.32.2` baseline
- `vendor/kiota` — pinned upstream submodule (source of truth)
- `temp/` — ignored scratch output for local generation and experiments

## Parity Workflow

- Start with the **Where we are** block in `plans/parity.md`; follow only the
  linked detail page needed for the current task
  (`plans/parity/open-work.md` for active work,
  `plans/parity/completed.md` for archived history).
- Keep `plans/parity.md` within **200 lines / 16,000 UTF-8 bytes**; move
  checklists, evidence and history into `plans/parity/`.
- Parity runs through the versioned
  [`porting-parity` skill](https://github.com/dsisnero/porting/tree/main/skills/porting-parity)
  and `porting` CLI. The live ledger is the ignored SQLite store at
  `plans/project/`; `plans/inventory/csharp_baseline.json` is the seed and
  review export, `porting.json` configures roots/store/scope, and
  `plans/parity_rules.yml` holds normalization rules. Legacy C# TSV ledgers and
  `scripts/check_*` helpers are retained as provenance only.
- See [plans/parity/migration.md](../plans/parity/migration.md) for the legacy
  import record, explained unmapped rows, and fresh-clone initialization.
- See [Resuming work](resuming.md) and [AGENTS.md](../AGENTS.md) for the session
  checklist, parity gate commands, definition of done, and commit conventions.

## Porting Workflow

1. **Pick the next feature** — Read `plans/parity.md` **Where we are** and
   `plans/parity/open-work.md`.
2. **Understand upstream** — Read the relevant upstream Kiota source in
   `vendor/kiota/` and the nearest upstream tests.
3. **Write RED spec** — Port upstream tests as failing Crystal specs; never
   weaken assertions.
4. **Implement GREEN** — Port the behavior, preserving semantics exactly.
5. **Verify** — Run `make lint` and `make test` (plus `make build` or generated
   client smoke tests when CLI/output changes).
6. **Record and commit** — Update the live ledger through the `porting` CLI,
   export `plans/inventory/csharp_baseline.json`, update `plans/parity.md`
   (including **Where we are**), then commit atomically.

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

The `openapi_examples` repo at `../openapi_examples` is a sibling shard that
depends on this checkout via a path dependency. Build and run it with:

```bash
cd ../openapi_examples
shards install       # links ../openapi_cr into lib/openapi
shards build         # builds bin/openapi_examples
./bin/openapi_examples <token>
```

See [`../openapi_examples/README.md`](../openapi_examples/README.md) for
per-project build/run commands (Azure, GitHub, Petstore, Microsoft Graph,
bounded clients, union fixtures) and token requirements. `make examples`
regenerates the generated clients in `../openapi_examples/<server>/src` using
the current worktree. The Azure CLI uses a generated `AzureResources` client
from the official Azure Resource Manager schema downloaded into
`../openapi_examples/azure/openapi/specification/` with `openapi download`
(refresh with `make -C ../openapi_examples/azure update-schema`, regenerate
with `make -C ../openapi_examples/azure generate`), and the local
`examples/*.cr` scripts use the generated `LocalGraphClient` from
`examples/msgraph/local_examples.json`. For a bounded client that is fast to
compile and suitable for a focused smoke test, invoke the CLI with
`-i '/path#METHOD'`. Keep an example program outside the generated output so
regeneration does not overwrite it.

Verify supported projects in the separately checked-out examples without
modifying that repository, and report excluded stale/artifact projects with
reasons:

```bash
make example-projects                  # all supported projects (includes local examples)
PROJECT=azure make example-projects    # one project
PROJECT=local make example-projects    # local examples/*.cr + examples/msgraph/client
PROJECT=root make example-projects     # openapi_examples root entrypoint + spec
make example-full-graph                # isolated stale full Graph regeneration in temp/
```

Project classifications and per-project compile/run gates are recorded in
[plans/parity/example-projects.md](../plans/parity/example-projects.md).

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
