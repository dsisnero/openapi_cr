# Porting-Parity Migration Record

Status: historical completed snapshot for the original `v1.32.2` baseline
(2026-12-20; current pin is `v1.40.0`, see
[vendor-v1.40.0.md](vendor-v1.40.0.md)). Live handoff:
[parity.md](../parity.md). This page records the one-time migration from the
legacy C# TSV ledgers to the versioned `porting-parity` SQLite workflow.

## Tooling and configuration

- CLI: verified cached release `v0.1.4` via the installed skill resolver
  (`~/.cache/porting/v0.1.4/darwin-aarch64/porting`).
- Capabilities: `protocol_version` 1, `capability` `porting.cli-v1`,
  `native_discovery` true, `typed_extraction` true, `process_backend` true,
  `process_verification` true, `sqlite` true, `typed_reconcile` true.
- Config: [`porting.json`](../../porting.json) sets `source_root` to
  `vendor/kiota`, `target_root` to `.`, the SQLite store to `plans/project`
  (ignored), and the 84-ID curated planning scope. Rules:
  [`plans/parity_rules.yml`](../parity_rules.yml) (`csharp` → `crystal`,
  `match_owner: false` because C# discovery lacks qualified names and three
  reviewed renames).
- Baseline: 745 rows discovered from the 63 source/test files referenced by the
  migrated ledgers. Baseline metadata: source revision
  `eb0666c77234695508d65c00ab03827733d87557`, parser mode `tree-sitter`
  (version 15, tool version 1), `source_manifest_sha256`
  `26799521d79bc2aca614204cbb66e385b24acc44b1c720022a8b1546b217a59c`.
- Seed/export: [`plans/inventory/csharp_baseline.json`](../inventory/csharp_baseline.json)
  and [`csharp_baseline.merged.json`](../inventory/csharp_baseline.merged.json)
  have the same SHA-256 (`689659edba7684079b4eacfa42e50accd2b31c8386d121c23631c9254ee92136`).
- Store: project ID `60c80be06987af9e6d8818900011cc10`, revision 0, initialized
  from the merged seed. The exported manifest matches the store with 0 row
  differences: 44 `ported`, 36 `partial`, 664 `missing`, 1
  `intentional_divergence`.

## Strict import reports

All three imports reported `migration_complete: true`, `unmatched: []`,
`conflicts: []`, `untransferred_by_status: {}`, and `import_map: {}` (no
reviewed identity map was required; pending decisions: 0).

| Legacy ledger | SHA-256 | Matched/updated | Report (SHA-256) |
|---|---|---|---|
| `plans/inventory/csharp_port_inventory.tsv` | `e88fb521e3733c427c58e877c63175d9e88a16c61feb9f66f50d80bce528cd8a` | 54/54 | [`import-port-review.json`](../generated/parity/csharp/import-port-review.json) (`f9d91cbeed40298559210c9e66324fb2514ba8f6cfe9d7ea7e37e2a511bc37f2`) |
| `plans/inventory/csharp_test_parity.tsv` | `e81e30d5bebe6d554dd4fe158243eda03a1b3343f620d9c6cc115774fb1ba8ef` | 18/18 | [`import-test-review.json`](../generated/parity/csharp/import-test-review.json) (`fa398dcd66bf2faa99919bf581912d4be1c5fda7f6238399a83c9d230610a82c`) |
| `plans/inventory/kiota_builder_port_inventory.tsv` | `25c9c6e6aa8443c52c555564f367838999a1dc30d57f5bfff2e7b5956b371755` | 12/12 | [`import-kiota-review.json`](../generated/parity/csharp/import-kiota-review.json) (`638a605fcffedf2a65fb962c39094908a0f405b95bb489d5c356d607d4f11d5b`) |

Import input hashes recorded in the reports: fresh baseline
`6eae1efe8d979c5d306f5c24a6e5421ea3a4700bbb4d55f7a92741f90e56d6e8`;
intermediate after-port baseline
`6d1bf56168636383504aea3a45007fb2287c5bb82e31867a036a6a43a1829258`;
intermediate after-test baseline
`ac5b0c5ee603616ae7c165d96f2f5c9627b7b30a5bcaf8292dae0a2466d29d62`.

`plans/inventory/csharp_source_parity.tsv` (SHA-256
`339aea363305a583b89bb4d6645b0eced8ebf3b62198be5191e623196de7f2f0`) is
a retired duplicate source manifest for the same 54 IDs with older statuses and
notes. It was not imported because it conflicts with the curated
`csharp_port_inventory.tsv` decisions; it is retained as provenance together
with the other legacy TSV ledgers and `scripts/check_*` helpers.

## Store gates

- `inventory`: 745 rows, revision 0.
- `audit`: `ok: true`, `errors: []`, `missing: []`, `stale: []`. Warnings:
  `declaration discovery is complete; 63 test-provider report(s) failed`
  (discovery-only C# test-provider diagnostic) and `661 ledger row(s) outside
  the configured scope` (curated 84-ID scope).
- `reconcile --typed`: status `partial`; 59/84 in-scope mappings matched, 25
  explained `unmapped_source` rows, no in-scope `ambiguous` mapping. Snapshot
  report: [`report.json`](../generated/parity/csharp/report.json) (SHA-256
  `58fe95716a472ce3789cee6573bdf636c641b86061926c9c14da0964c61091ae`).
  654 `missing_signature` source diagnostics are expected for discovery-only
  C#. Completion policy remains disabled; imported `ported` statuses are legacy
  decisions, not completion receipts.

## Ledger reconciliation follow-up (revision 3)

Three in-scope rows that were still marked `missing` from the legacy ledger are
implemented in Crystal and were reconciled through `porting update` to `partial`
with implementation and test references:

- `src/Kiota.Builder/CodeDOM/CodeMethod.cs::type::PagingInformation` →
  `src/openapi_generator/code_dom/code_method.cr` and
  `spec/extensions/kiota_builder_spec.cr`
- `src/Kiota.Builder/PathSegmenters/IPathSegmenter.cs::interface::IPathSegmenter` →
  `src/openapi_generator/path_segmenters/i_path_segmenter.cr` and
  `spec/path_segmenters/common_path_segmenter_spec.cr`
- `src/Kiota.Builder/PathSegmenters/CommonPathSegmenter.cs::type::CommonPathSegmenter` →
  `src/openapi_generator/path_segmenters/common_path_segmenter.cr` and
  `spec/path_segmenters/common_path_segmenter_spec.cr`

Current store state after export: revision 3; 44 `ported`, 39 `partial`,
661 `missing`, 1 `intentional_divergence`; no in-scope rows remain `missing`.
Exported manifest SHA-256:
`ab9086de86847b47b7e7c4b2a2e1392e001f1b661340e139f580d23e1c22b648`.
Audit remains `ok: true` with 0 errors. Reconcile report SHA-256 after the
ledger update: `baa4b1474d4a4c0e1bc3464775a45736c65278cc383bdff0f62db9e500a6771a`.
Completion policy remains disabled, so these are `partial` references rather
than execution-certified `ported` receipts.

## Explained in-scope unmapped_source rows

- **18 test classes** `tests/Kiota.Builder.Tests/...::type::*Tests`: Crystal
  counterparts are spec files rather than same-named class symbols; the ledger
  rows reference those spec files directly.
- **4 KiotaBuilder methods** whose Crystal behavior is inlined, split, or
  renamed: `AddPropertyForQueryParameter`
  (`create_operation_parameter_class` / `query_parameter_type`),
  `AddRequestBuilderMethodParameters` (writer `build_params` / shared
  `RequestConfiguration`), `CreateModelDeclarations` (split across
  `create_model_class`, `create_model_enum`, inline model helpers, and
  `create_composed_type`), and `GetExecutorMethodReturnType`
  (`create_single_operation_method` and inline response-type helpers).
- **`CodeClass.ClassDeclaration`**: nested C# declaration with no standalone
  Crystal type (tracked as partial to `code_class.cr`).
- **`ProprietableBlock`**: the generic Crystal declaration
  `abstract class ProprietableBlock(TBlockKind, TBlockDeclaration)` exists in
  `src/openapi_generator/code_dom/proprietable_block.cr`, but the released
  target extractor emits no symbol for this generic class.
- **`OpenApiSettingsExtensions`**: intentional divergence with no Crystal
  implementation; documented by the ledger row and this plan.

## Parser-compatibility source repairs

The released `tree-sitter-crystal` grammar rejected three valid Crystal
constructs and rejected the reconciliation scan. Behavior-preserving rewrites
were applied:

- `src/openapi_generator/code_dom/code_class.cr`: array splat literal replaced
  with an explicit append loop.
- `src/openapi_generator/kiota_builder.cr`: `&.nullable=(...)` and
  `&.type_definition=(...)` setter shorthand replaced with regular
  control-flow/assignment (`# ameba:disable Style/VerboseBlock` on the
  requested short block).
- `src/openapi_generator/model.cr`: `property in` replaced with annotated
  `in_parameter` plus `in`/`in=` accessors preserving the JSON `in` key.

Gates after these changes: `make lint` passed; `make test` passed (807
examples, 0 failures, 0 errors, 0 pending).

## Fresh clone initialization

The SQLite store is ignored. On a fresh clone, resolve the versioned CLI and
initialize from the committed export:

```bash
SKILL_DIR="${SKILL_DIR:-$HOME/.config/opencode/skills/porting-parity}"
PORTING_BIN="$(sh "$SKILL_DIR/scripts/resolve.sh")"
printf '%s\n' '{"version": 1, "store": "project", "seed": "plans/inventory/csharp_baseline.json", "completion": true, "reviewed_migration": true}' > temp/init.json
"$PORTING_BIN" initialize --config porting.json --request temp/init.json
```
