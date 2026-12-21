# OpenAPI Examples Project Classification

Status: completed snapshot for Feature 34 (updated 2026-12-21). Live handoff:
[parity.md](../parity.md). External checkout checked:
`../openapi_examples` (override with `OPENAPI_EXAMPLES_DIR`).

Verification never writes into `../openapi_examples`. Supported projects are
built into a temporary directory with `CRYSTAL_PATH` preferring this worktree's
`src/` and `lib/` over any stale `lib/openapi` symlink.

## Gate command

```bash
make example-projects                 # verify every supported project
PROJECT=azure make example-projects   # optional single-project iteration
```

The script prints each supported project's gate and always reports excluded
projects with their reason.

## Supported projects

| Project | Path(s) | Classification | Verification gate | Result |
|---|---|---|---|---|
| Azure ARM CLI | downloaded official Azure schema under `azure/openapi/specification/` (2021-04-01 resources + common-types), `azure/src/generated/`, CLI wrapper in `azure/src/` | generated client from official Azure ARM OpenAPI schema (filtered to CLI operations) + manually maintained CLI/auth wrapper | `crystal spec azure/spec`; `crystal build azure/src/main.cr` | pass (15 specs) |
| GitHub client and examples | `github/src/`, `github/examples/`, `github/spec/` | generated-current | build client, `github_example.cr`, `gh_auth.cr`; `crystal spec github/spec` | pass (2 specs) |
| Petstore client | `petstore/src/` | generated-current | `crystal build petstore/src/pet_store.cr` | pass |
| Full Microsoft Graph client | `msgraph/src/` | generated-current (migrated legacy full Graph) | `crystal build msgraph/src/ms_graph.cr` | pass |
| Bounded Graph photo | `msgraph_photo/src/` | generated-current (bounded) | `crystal build msgraph_photo/src/main.cr` | pass |
| Bounded Graph messages | `msgraph_messages/src/` | generated-current (bounded) | `cd msgraph_messages && crystal build src/main.cr` | pass |
| Root OpenAPI examples entrypoint | `src/openapi_examples.cr`, `spec/`, `msgraph/src/` | manually maintained entrypoint over migrated Graph | build root; `crystal spec spec` | pass (3 specs) |
| Union E2E fixtures | `src/union/`, `src/union_client/`, `test_union_client.cr` | generated-current fixtures | build/run `test_union_client.cr`; build both clients | pass (`ALL TESTS PASSED`) |
| Petstore union fixture | `src/petunion/`, `test_petstore_union.cr` | generated-current fixtures | build/run `test_petstore_union.cr` | pass (`ALL TESTS PASSED`) |
| Local OpenAPI Cr examples | `examples/*.cr`, `examples/msgraph/local_examples.json`, `examples/msgraph/local_client/`, `examples/msgraph/client/` | generated `LocalGraphClient` from bounded Graph schema + manually maintained scripts; full legacy Graph client also compiles | compile all scripts + generated Graph clients | pass |

## Excluded projects and artifacts

| Item | Classification | Reason |
|---|---|---|
| `cleanup_contacts`, `create_contacts`, `openapi_examples`, `msgraph_query_params`, `query_params_example`, `pet_store`, `git_hub_client`, `gh_auth`, `bin/*` | unsupported | Compiled artifacts with no source project entrypoint. |
| `fix_requires.cr`, `fix_inherit.sh`, `*.json` | unsupported | Maintenance helpers and specification inputs, not example projects. |
| `src/github/`, `src/petstore/`, `src/msgraph/` duplicates | unsupported | Untracked legacy-layout duplicates; supported generated clients live under `github/` and `petstore/`. |

## Isolated full Graph regeneration

The legacy full Graph tree was also migrated in place to current require
resolution and numeric types (see [legacy Graph migration](legacy-msgraph.md)),
and is now a supported compile gate. For a fresh full regeneration without
touching the external checkout, use the isolated target:

```bash
make example-full-graph
# equivalent to:
./bin/openapi generate -d examples/msgraph/msgraph_v1_latest.json \
  -o ./temp/msgraph-full --client-name MsGraph --models-name Models
```

On 2026-12-20 this exited 0 and generated 30,803 files into the ignored
`temp/msgraph-full/` target (421.23s), leaving `../openapi_examples/msgraph`
unchanged. The default `make example-projects` gate excludes the full Graph
project because regeneration is expensive and the previously verified compile
gate is bounded in Feature 33; the target remains available for isolated
regeneration when needed.

## Final verification

- `make example-projects` — pass (all supported external projects plus
  `PROJECT=root` and `PROJECT=local`; local `examples/*.cr` and
  `examples/msgraph/client` compile gates pass)
- `make example-corpus` — pass
- `make format`, `make lint`, `make test` — pass (811 examples, 0 failures)
- `make build` — release CLI built (refreshes `bin/openapi`)
