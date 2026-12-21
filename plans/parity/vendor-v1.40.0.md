# Vendor Refresh: Kiota v1.32.2 → v1.40.0

Status: baseline refreshed 2026-12-21. Live handoff:
[parity.md](../parity.md); active work queue:
[open-work.md](open-work.md).

## Pin

- Previous: `microsoft/kiota` `v1.32.2` at
  `eb0666c77234695508d65c00ab03827733d87557`
- Current: `microsoft/kiota` `v1.40.0` at
  `baf6a48ac357dd890745fd6fba110510a4f13a41`
- `vendor/kiota` was moved to the `v1.40.0` tag and the submodule pointer
  updated.

## Refresh inputs and store

- Previous export retained for audit:
  [`plans/inventory/csharp_baseline.prev.json`](../inventory/csharp_baseline.prev.json)
  (SHA-256 `ab9086de86847b47b7e7c4b2a2e1392e001f1b661340e139f580d23e1c22b648`,
  745 rows).
- New export:
  [`plans/inventory/csharp_baseline.json`](../inventory/csharp_baseline.json)
  (797 rows, source revision `baf6a48ac357dd890745fd6fba110510a4f13a41`,
  source manifest SHA-256
  `f0de2fe07a4a009d87acd023232fc573d16ff74aa2d4d4015979e3c9bef99575`,
  63 scoped source/test paths).
- Row status after refresh: 44 `ported`, 39 `partial`, 713 `missing`, 1
  `intentional_divergence`. Current v1.40 follow-up status (revision 20): 44
  `ported`, 52 `partial`, 700 `missing`, 1 `intentional_divergence`.
- Store: reinitialized as a refresh-enabled, completion-enabled SQLite store
  (project ID `0786228fa2fdfeeaf4df89482eb36d42`, revision 0, 797 rows) from the
  curated v1.40.0 manifest. `porting.json` keeps the curated 84-ID planning
  scope and pins `workflow.refresh` to the active v1.40.0 manifest for the next
  bump. The previous v1.32.2 store was archived only in ignored `temp/` before
  reinitialization; it is not committed.

## Vendor diff

Artifacts:
[`plans/generated/parity/csharp/refresh-v1.32.2-v1.40.0/`](../generated/parity/csharp/refresh-v1.32.2-v1.40.0/).

- `vendor-diff --from eb0666c77234695508d65c00ab03827733d87557
  --to baf6a48ac357dd890745fd6fba110510a4f13a41 --include-tests --include-added
  --emit-refresh DIR --out DIR` with the 63 baseline include paths.
- Files: 11 changed (8 source, 3 tests), 0 added/deleted/renamed outside
  additions; `data_files: []`.
- Declarations: 745 tracked/compared, 707 unchanged, **38 changed**, **0 moved**,
  **0 retired**, **52 added**, 0 added outside scope.
- Emitted proposal SHA-256:
  `6bc3b43efd0af615a0ed3e698b0b7f65802aca5cb65e711bd036385f5c560cae`
  (745 survivors, 52 additions, 0 retirements, 0 identity conflicts).
- `porting refresh` against the emitted `old_manifest.json` /
  `new_manifest.json` reproduced the same proposal SHA-256.
- Because this bump is additions-only (no retire/move anchor for a reviewed
  `migrate` request), the new manifest was seeded directly into a
  refresh-enabled store after preserving the prior export; the emitted
  old/new manifest, proposal, scope, stale-completion list, typed source
  snapshots and `vendor-diff.json` remain in the refresh artifact directory.

## Stale completion queue

[`stale-completion.json`](../generated/parity/csharp/refresh-v1.32.2-v1.40.0/stale-completion.json)
lists **7 priority-0 changed `ported` methods** (all in
`src/Kiota.Builder/KiotaBuilder.cs`); verification policies are not configured
(`missing_policies: 7`), so they remain pending completion receipts:

- `GetPrimitiveType` — numeric-string scalar unions with numeric formats ported;
  covering specs in `spec/extensions/schema_extensions_spec.cr`
- `GetExecutorMethodReturnType` — HEAD default result maps to `Nil`; covering
  specs in `spec/extensions/kiota_builder_v1_40_spec.cr`
- `CreateProperty` — primitive default normalization/invalid omission and
  schema deprecation metadata ported
- `CreateRequestBuilderClass` — child path deprecation propagation ported
- `AddPropertyForQueryParameter` — singleton `allOf` schema unwrapping ported
- `CreateModelDeclarations` — nullable `oneOf`/`anyOf` reference squish ported;
  dynamicRef/2020-12 binding remains pending (next feature; see
  [`open-work.md`](open-work.md) for upstream test/fixture pointers)
- `AddRequestBuilderMethodParameters` — multipart structured-mime priority,
  encoding/default property selection, and multipart model retention ported;
  covering specs in `spec/extensions/kiota_builder_v1_40_spec.cr`

Webhook model generation (`CreateWebhookModels` / `TrackWebhookModels`) from
the added declarations was also ported and covered by
`spec/extensions/kiota_builder_v1_40_spec.cr`; those ledger rows are now
`partial`. Multipart helper declarations (`IsSupportedMultipartDefault`,
`IsMultipartFormDataSchema`, `IsMultipartTopMimeType`) and the upstream
multipart request-body tests are also characterized there and tracked as
`partial`. The remaining changed/added declarations are tracked for the next
baseline porting batches.

## Gates

- `porting inventory --config porting.json`: 797 rows, revision 20.
- `porting audit --config porting.json --language csharp`: ok, `errors: []`,
  `missing: []`, `stale: []`; warnings: 63 test-provider diagnostics and 713
  ledger rows outside the curated 84-ID scope.
- `porting reconcile --typed ...`: status `partial`, 121 overall matched,
  635 `unmapped_source`, 41 `ambiguous`; in-scope 59/84 matched, 25 explained
  `unmapped_source`, 0 in-scope `ambiguous`; 705 `missing_signature`
  diagnostics expected for discovery-only C#. Snapshots were regenerated.
- `make lint`: pass; `make test`: 829 examples, 0 failures, 0 errors.
