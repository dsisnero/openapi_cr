# Kiota → Crystal Parity Plan

Upstream: [`vendor/kiota`](../vendor/kiota) at `v1.32.2` (C# Kiota Builder,
commit `eb0666c77234695508d65c00ab03827733d87557`)
Target: Crystal generator and runtime under [`src/`](../src/)
Live ledger: SQLite store at `plans/project/` (ignored); seed and review export:
[`plans/inventory/csharp_baseline.json`](inventory/csharp_baseline.json)
Legacy provenance ledgers: [`csharp_port_inventory.tsv`](inventory/csharp_port_inventory.tsv),
[`csharp_source_parity.tsv`](inventory/csharp_source_parity.tsv),
[`csharp_test_parity.tsv`](inventory/csharp_test_parity.tsv),
[`kiota_builder_port_inventory.tsv`](inventory/kiota_builder_port_inventory.tsv)
Detail pages: [open work](parity/open-work.md) · [reachability](parity/reachability.md) · [example projects](parity/example-projects.md) · [legacy Graph migration](parity/legacy-msgraph.md) · [deferred CLI](parity/deferred-cli.md) · [migration record](parity/migration.md) · [completed history](parity/completed.md) · [historical checklist](parity_latest.md)

## Where we are

- **Current focus:** No open implementation chunk is queued. The one-time
  `porting-parity` adoption, Feature 34 example-repository gate, Feature 33
  reachability residual, and Feature 3 legacy full Graph migration are complete;
  Feature 6 `rpc`/`client` management is closed as an intentional deferral in
  [deferred CLI](parity/deferred-cli.md). The versioned `porting` CLI owns the
  live SQLite ledger at `plans/project/`, with `plans/inventory/csharp_baseline.json`
  as the seed/review export and `plans/parity_rules.yml` as normalization rules.
- **Next up (ordered):**
  1. None queued; reopen deferred `rpc`/`client` CLI management only if
     explicitly required.
- **Area status:**
  - OpenAPI model, CodeDOM, URL tree, Crystal generator/runtime — complete per
    the feature history in [completed history](parity/completed.md).
  - Reachability closure specs — complete; recursive, discriminator-mapped
    derived, and shared response-model closure specs plus the discriminator
    sibling-trim fix are recorded in [reachability](parity/reachability.md).
  - Example corpus and example-repository gate — complete; classification,
    isolated full Graph regeneration, and `make example-projects` details are
    in [example projects](parity/example-projects.md).
  - Legacy full Graph example — migrated to current require resolution/numeric
    types and passing the compile gate; see
    [legacy Graph migration](parity/legacy-msgraph.md).
  - Inventory reconciliation and `porting-parity` adoption — complete; store
    revision 3, 745 rows (44 `ported`, 39 `partial`, 661 `missing` outside the
    curated scope, 1 `intentional_divergence`; no in-scope rows are `missing`);
    details in [migration record](parity/migration.md).
  - Kiota CLI compatibility — supported generate options complete; `rpc` and
    `client` management are intentionally deferred/out of scope, recorded in
    [deferred CLI](parity/deferred-cli.md).
- **Last commit:** `5d336925` — `fix: support official Swagger schemas and registry downloads`.
- **Gates (last verified 2026-12-21):** `make lint` passes; `make test` passes
  (811 examples, 0 failures); `make build`, `PROJECT=azure make example-projects`,
  and `PROJECT=local make example-projects` pass (the earlier full
  `make example-projects` and `make example-corpus` gates also passed on
  2026-12-20). `porting inventory` ok (745 rows, revision 3); `porting audit`
  ok (`errors: []`, warnings: 63 C# test-provider diagnostics and 661 rows
  outside the curated 84-ID scope); `porting reconcile --typed` status `partial`
  (59/84 in-scope matched, 25 explained `unmapped_source` rows in
  [migration record](parity/migration.md), no in-scope `ambiguous`); the typed
  target snapshot was regenerated. Completion policy remains disabled; imported
  `ported` rows are legacy decisions, not completion receipts.
- **Gotchas:** Keep the replacement gates on the versioned `porting` CLI; never
  use the retired TSV drift scripts as a C# gate, and never edit the exported
  manifest to change status. Legacy TSVs remain provenance only. Use the 63
  source include paths recorded in the baseline manifest scope when reconciling.

## Current verification baseline

- [x] Crystal formatting check passes: `crystal tool format --check src spec`
- [x] Crystal regression suite passes (see **Where we are** for the latest count)
- [x] Ameba baseline is green (`spec/**/*` intentionally excluded)
- [x] Inventory manifests are migrated to `porting-parity` and reconciled with
  the current generator; see [migration record](parity/migration.md)

## Open work

No open parity work remains. The closed Feature 6 deferral decision is recorded
in [`plans/parity/deferred-cli.md`](parity/deferred-cli.md); see
[`plans/parity/open-work.md`](parity/open-work.md) for the handoff.

## Completed work and history

- [`plans/parity/completed.md`](parity/completed.md) — archived snapshot of the
  completed work summary and features 1–41 (preserved checklists, evidence and
  commit references).
- [`plans/parity/reachability.md`](parity/reachability.md) — Feature 33 residual
  red specs, discriminator sibling-trim fix, and verification evidence.
- [`plans/parity/example-projects.md`](parity/example-projects.md) — Feature 34
  example-project classification, verification gates, excluded projects, and
  isolated full Graph regeneration evidence.
- [`plans/parity/legacy-msgraph.md`](parity/legacy-msgraph.md) — Feature 3
  residual migration of the legacy full Graph example and compile gate evidence.
- [`plans/parity/deferred-cli.md`](parity/deferred-cli.md) — Feature 6 residual
  decision deferring experimental `rpc` and workspace `client` management.
- [`plans/parity/migration.md`](parity/migration.md) — completed legacy TSV to
  `porting-parity` migration record (import reports, hashes, gates, explained
  unmapped rows, parser-compatibility repairs).
- [`plans/parity_latest.md`](parity_latest.md) — earlier detailed completion
  checklist (archived; open work is sequenced in this file and
  [`plans/parity/open-work.md`](parity/open-work.md)).

## How to resume

1. Read the **Where we are** block above; do not re-derive state from git.
2. Open only the linked detail page needed for the current task
   ([open work](parity/open-work.md) for active items;
   [completed history](parity/completed.md) or
   [parity_latest.md](parity_latest.md) only when checking evidence).
3. Skim `git log --oneline -10` and `git status`, then run `make lint`, `make test`,
   and the `porting-parity` gates in [docs/resuming.md](../docs/resuming.md).

## Update rules

- Every implementation phase must contain an observable input-to-generated-output behavior, not a lone helper or ledger edit.
- Before editing implementation, add the full red-green checklist: upstream source/test, focused spec, output/compile smoke, full gates, and the planned commit.
- Do not start the next phase until every checkbox in the current feature is `[x]` and its commit exists.
- Keep documentation-only inventory reconciliation separate from implementation parity features; it may not substitute for one.
- Mark `[x]` only after focused parity specs, generator/runtime smoke, full Crystal suite, format, lint, and CLI build pass.
- Update the SQLite ledger through `porting update`/`complete`, then run `export` to `plans/inventory/csharp_baseline.json`; never hand-edit the export.
- Keep this file within **200 lines / 16,000 bytes**; move detailed checklists, references and history into `plans/parity/` and update the links above.

Last updated: 2026-12-21
