# Legacy Full Graph Example Migration

Status: completed snapshot (2026-12-20). Live handoff: [parity.md](../parity.md).
This page records the Feature 3 residual migration of the legacy full Microsoft
Graph project in `../openapi_examples/msgraph`.

## Migrated tree

- Path: `../openapi_examples/msgraph/src`
- Client: `MsGraph` (`ms_graph.cr`, `openapi.lock` retained)
- The legacy tree predated current require resolution and numeric type mapping:

1. `msgraph/src/models.cr` was synced with the current-generated model require
   manifest (4,442 model requires, all resolving to files present in the tree).
2. `msgraph/src/models/pstn_call_log_row.cr` replaced the unavailable `Decimal`
   type with `Float64` for `charge` and `connection_charge`, matching current
   generator output.
3. Existing `ms_graph.cr`, root request builder, and lock metadata were kept in
   place; the root `src/openapi_examples.cr` entrypoint and `spec/` were migrated
   to require the canonical `msgraph/src/ms_graph` and `msgraph/src/models`
   paths instead of the duplicate `src/msgraph` path. Unrelated example work in
   `../openapi_examples` was not modified.

## Passing gate

```bash
cd ../openapi_examples
CRYSTAL_PATH="$PWD/../openapi_cr/src:$PWD/../openapi_cr/lib:$PWD/lib:$CRYSTAL_PATH" \
  crystal build msgraph/src/ms_graph.cr -o ../openapi_cr/temp/example-verify/msgraph
```

Result: compiles to a 6.0 MB executable (14.35s with warm cache), exit 0.
`make example-projects` now includes `msgraph` in its supported projects and
runs the same compile gate in an isolated temporary output.

The isolated full regeneration target remains available as
`make example-full-graph` (writes 30,803 files into ignored
`temp/msgraph-full` without touching `../openapi_examples`).

## Verification

- `PROJECT=msgraph make example-projects` — pass
- `make example-projects` — pass
- `make format`, `make lint`, `make test` — pass (810 examples, 0 failures)
- `make example-corpus`, `make build` — pass
