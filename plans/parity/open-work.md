# Open Parity Work

Status: live detail for open items referenced from [parity.md](../parity.md).
Updated: 2026-12-20. Completed history and evidence live in
[completed.md](completed.md), the completed legacy-ledger migration lives in
[migration.md](migration.md), and the completed example-repository gate lives in
[example-projects.md](example-projects.md). Do not duplicate archived narratives
here.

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

Completed context is in [completed.md](completed.md) under Feature 3; the
current example-project classification and isolated regeneration target are in
[example-projects.md](example-projects.md).

## Feature 6 residual: deferred CLI commands

Scope: missing `generate` options and commands beyond the supported surface.

- [ ] Treat `rpc` and `client` management as separate future features only when
      required.

Completed context is in [completed.md](completed.md) under Feature 6.
