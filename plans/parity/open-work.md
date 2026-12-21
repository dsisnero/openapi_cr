# Open Parity Work

Status: live detail for open items referenced from [parity.md](../parity.md).
Updated: 2026-12-20. Completed history and evidence live in
[completed.md](completed.md); the completed legacy-ledger migration lives in
[migration.md](migration.md). Do not duplicate archived narratives here.

## Feature 34: Example-repository regeneration and compatibility gate

Scope: make the separately checked-out examples a trustworthy compatibility
signal rather than a mixture of current bounded output and stale generated code.

- [ ] Classify every `../openapi_examples` project as generated-current,
      manually maintained, unsupported, or stale; record the command and
      expected compile/run gate.
- [x] Match Kiota's `CleanupSymbolName` lifecycle for URL-tree navigation
      symbols, so OData function segments with quoted arguments emit valid
      Crystal identifiers; an isolated regenerated full Graph root compiles with
      its `Me::MeRequestBuilder` navigation require.
- [ ] Regenerate the stale full Graph project into an isolated target or migrate
      its require/name layout without overwriting unrelated example work.
- [ ] Add a repeatable Make target that verifies every supported example and
      reports excluded projects with a reason.
- [ ] Run all supported example builds/runs, the Crystal suite, format, lint,
      and release CLI build.

Commit: `test: verify regenerated OpenAPI examples`

## Feature 33 residual: bounded reachability specs

Scope: make operation-scoped generation robust for broad real-world schemas,
with Microsoft Graph `/me` as the regression target and Kiota reachability as
the behavioral contract.

- [ ] Add red specs for recursive, discriminator-derived, and shared
      response-model closure without sibling over-expansion.

Completed context is in [completed.md](completed.md) under Feature 33
(`perf: bound broad Graph operation generation`).

## Feature 3 residual: legacy example migration

Scope: make the checked-in OpenAPI corpus and external `../openapi_examples`
project a reproducible generator and compile smoke-test gate.

- [ ] Regenerate or separately migrate the legacy full `../openapi_examples/msgraph`
      tree; it predates current require/name resolution and is not a passing
      corpus gate.

Completed context is in [completed.md](completed.md) under Feature 3.

## Feature 6 residual: deferred CLI commands

Scope: missing `generate` options and commands beyond the supported surface.

- [ ] Treat `rpc` and `client` management as separate future features only when
      required.

Completed context is in [completed.md](completed.md) under Feature 6.
