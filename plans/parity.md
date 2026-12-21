# Kiota → Crystal Parity Plan

Upstream: [`vendor/kiota`](../vendor/kiota) at `v1.40.0` (C# Kiota Builder,
commit `baf6a48ac357dd890745fd6fba110510a4f13a41`)
Target: Crystal generator and runtime under [`src/`](../src/)
Live ledger: SQLite store at `plans/project/` (ignored); seed and review export:
[`plans/inventory/csharp_baseline.json`](inventory/csharp_baseline.json)
Legacy provenance ledgers: [`csharp_port_inventory.tsv`](inventory/csharp_port_inventory.tsv),
[`csharp_source_parity.tsv`](inventory/csharp_source_parity.tsv),
[`csharp_test_parity.tsv`](inventory/csharp_test_parity.tsv),
[`kiota_builder_port_inventory.tsv`](inventory/kiota_builder_port_inventory.tsv)
Detail pages: [open work](parity/open-work.md) · [vendor v1.40.0 refresh](parity/vendor-v1.40.0.md) · [reachability](parity/reachability.md) · [example projects](parity/example-projects.md) · [legacy Graph migration](parity/legacy-msgraph.md) · [deferred CLI](parity/deferred-cli.md) · [migration record](parity/migration.md) · [completed history](parity/completed.md) · [historical checklist](parity_latest.md)

## Where we are

- **Current focus:** Vendor baseline refreshed from Kiota `v1.32.2` to
  `v1.40.0` with the versioned `porting` CLI (`vendor-diff`, refresh manifest,
  baseline, export, audit, typed reconcile). Three v1.40 builder batches are
  committed: primitive/default/deprecation/query-schema/HEAD/nullable-squish
  fixes, webhook model generation, and multipart default-encoding selection
  with specs in `spec/extensions/kiota_builder_v1_40_spec.cr` and
  `spec/extensions/schema_extensions_spec.cr`. Only dynamicRef/2020-12 binding
  remains in the priority-0 stale queue. Details:
  [vendor v1.40.0 refresh](parity/vendor-v1.40.0.md).
- **Next up (ordered):**
  1. Finish `CreateModelDeclarations` dynamicRef/2020-12 binding in
     `src/openapi_generator/kiota_builder.cr` / `model.cr` using
     `vendor/kiota/tests/Kiota.Builder.Tests/KiotaBuilderDynamicRefTests.cs`
     and `tests/Kiota.Builder.IntegrationTests/*binding*.yaml`; add focused
     specs under `spec/extensions/kiota_builder_v1_40_spec.cr` and update the
     `CreateModelDeclarations` ledger row.
  2. Configure completion/verification policies (`missing_policies: 7`), issue
     receipts for the 7 stale `ported` methods, rerun the stale/audit/update
     gates, and export `plans/inventory/csharp_baseline.json`.
  3. Port the remaining changed/added declarations in feature-sized batches;
     candidate order and exact artifacts are in
     [`plans/parity/open-work.md`](parity/open-work.md).
  4. Reopen deferred `rpc`/`client` CLI management only if explicitly required.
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
  - Inventory reconciliation and `porting-parity` adoption — complete; vendor
    baseline refreshed to Kiota `v1.40.0`: 797 rows at revision 20 (44
    `ported`, 52 `partial`, 700 `missing`, 1 `intentional_divergence`), 38
    changed (7 `ported` stale, 31 `missing`), 52 added, 0 moved/retired; v1.40
    builder fixes, webhook models, and multipart defaults landed with specs;
    only dynamicRef binding remains from the stale implementation queue; details in
    [vendor v1.40.0 refresh](parity/vendor-v1.40.0.md) and
    [migration record](parity/migration.md).
  - Kiota CLI compatibility — supported generate options complete; `rpc` and
    `client` management are intentionally deferred/out of scope, recorded in
    [deferred CLI](parity/deferred-cli.md).
- **Last feature commit:** `bd7fb45d` — `port: select multipart bodies with structured mime defaults`.
- **Gates (last verified 2026-12-21):** `make lint` passes; `make test` passes
  (829 examples, 0 failures); `make build`, `PROJECT=azure make example-projects`,
  and `PROJECT=local make example-projects` pass (the earlier full
  `make example-projects` and `make example-corpus` gates also passed on
  2026-12-20). `porting inventory` ok (797 rows, revision 20); `porting audit`
  ok (`errors: []`, warnings: 63 C# test-provider diagnostics and 713 rows
  outside the curated 84-ID scope); `porting reconcile --typed` status `partial`
  (121 overall matched, 635 `unmapped_source`, 41 `ambiguous`; in-scope 59/84
  matched, 25 explained `unmapped_source`, no in-scope `ambiguous`; 705
  `missing_signature` diagnostics); typed source/target snapshots were
  regenerated. Completion policy is enabled on the seeded store but no
  verification policies are configured yet (`missing_policies: 7` for the
  stale queue); imported `ported` rows remain legacy decisions, not completion
  receipts.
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

Vendor `v1.40.0` refresh follow-up is active: 6 of 7 priority-0 stale
`ported` methods are implemented and covered (only dynamicRef binding remains),
completion policies are unconfigured (`missing_policies: 7`), and 31 changed
`missing` plus 52 added declarations await review; the ordered queue and
resume commands are in [`plans/parity/open-work.md`](parity/open-work.md). The
closed Feature 6 deferral remains in
[`plans/parity/deferred-cli.md`](parity/deferred-cli.md).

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
- [`plans/parity/vendor-v1.40.0.md`](parity/vendor-v1.40.0.md) — vendor
  `v1.32.2 -> v1.40.0` refresh record, diff, stale queue and gate evidence.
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
