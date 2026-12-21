# Open Parity Work

Status: active vendor-refresh follow-up as of 2026-12-21. Completed history and
evidence live in [completed.md](completed.md), the completed legacy-ledger
migration lives in [migration.md](migration.md), the completed
example-repository gate lives in [example-projects.md](example-projects.md), the
completed legacy full Graph migration lives in
[legacy-msgraph.md](legacy-msgraph.md), the completed Feature 33 residual specs
live in [reachability.md](reachability.md), and the closed Feature 6 deferral
decision lives in [deferred-cli.md](deferred-cli.md).

The vendor baseline was refreshed from Kiota `v1.32.2` to `v1.40.0`; details
and refresh artifacts are in [vendor-v1.40.0.md](vendor-v1.40.0.md). Landed
v1.40 batches (all with specs in
`spec/extensions/kiota_builder_v1_40_spec.cr` /
`spec/extensions/schema_extensions_spec.cr`):

- primitive defaults/type mapping, deprecation, query-schema unwrapping, HEAD
  return type, nullable union squish (`6ff40897`)
- webhook request/response model generation (`7b92967d`)
- multipart structured-mime priority, encoding/default property selection, and
  multipart model retention (`bd7fb45d`)

## State snapshot

- Last feature commit: `bd7fb45d` (`port: select multipart bodies with structured mime defaults`).
- Baseline export: [`../inventory/csharp_baseline.json`](../inventory/csharp_baseline.json),
  797 rows, revision **20** (store project `0786228fa2fdfeeaf4df89482eb36d42`).
- Row statuses: 44 `ported`, 52 `partial`, 700 `missing`, 1
  `intentional_divergence`.
- Gates after the last feature: `make lint` pass; `make test` **829 examples,
  0 failures**; `make build` pass; `PROJECT=azure make example-projects` pass
  (15 examples); `PROJECT=local make example-projects` pass.
- `porting inventory` ok; `porting audit` ok (`errors: []`, warnings: 63 C#
  test-provider diagnostics and 713 rows outside the curated 84-ID scope);
  `porting reconcile --typed` status `partial` (121 matched overall, 635
  `unmapped_source`, 41 `ambiguous`; in-scope 59/84 matched, 25 explained
  `unmapped_source`, 0 in-scope `ambiguous`; 705 `missing_signature`
  diagnostics).
- `plans/generated/parity/csharp/refresh-v1.32.2-v1.40.0/` holds the reviewed
  refresh artifacts: `stale-completion.json`, `vendor-diff.json`,
  `proposal.json`, old/new manifests, scope, typed snapshots.

## Next up

1. **Port dynamicRef/2020-12 binding (remaining priority-0 stale item).**
   - This is the only stale method not finished:
     `src/Kiota.Builder/KiotaBuilder.cs::method::CreateModelDeclarations` in
     [`stale-completion.json`](../generated/parity/csharp/refresh-v1.32.2-v1.40.0/stale-completion.json).
   - Upstream code to port: `src/Kiota.Builder/KiotaBuilder.cs` methods
     `TryGetDynamicBindingSuffix`, `GetActiveDynamicBindingSuffix`,
     `ExtractAnchorName`, `ContainsDynamicReference`,
     `AddDynamicBindingTypeParameters`, `DynamicScopeFrame`, plus the
     `$dynamicRef` resolution block in `CreateModelDeclarations` and binding
     suffix propagation through `CreateModelDeclarationAndType`,
     `CreateInheritedModelDeclaration`, `CreateComposedModelDeclaration`,
     `CreateCollectionModelDeclaration`, and `GetClassNameNotUsedByComponent` /
     `GetComponentModelNames`.
   - Crystal model work: parse `$dynamicRef` and `$defs` / `$dynamicAnchor` as
     needed in `src/openapi_generator/model.cr`, then add a dynamic scope stack
     and anchor resolution to `src/openapi_generator/kiota_builder.cr`.
   - Upstream tests/fixtures: `vendor/kiota/tests/Kiota.Builder.Tests/KiotaBuilderDynamicRefTests.cs`
     and `vendor/kiota/tests/Kiota.Builder.IntegrationTests/*binding*.yaml`
     (array-root, generic, inherited, inline, mixed-anchor, multi-anchor,
     multi-candidate, multi-error-inline, multi-inline, namespaced, nested,
     no-operation-id, recursive-generic, request-body-generic,
     request-response-inline, unresolved-dynamicref).
   - Deliverable: focused specs in `spec/extensions/kiota_builder_v1_40_spec.cr`,
     updated `CreateModelDeclarations` (and added dynamicRef helper) rows via
     `porting update`, fresh `export`, refreshed typed snapshots, and parity docs.
   - Expected gate sequence: `make lint`, `make test`, `make build`, targeted
     example gates, then `porting inventory`, `audit`, `reconcile --typed`,
     `update`, `export`.

2. **Configure completion/verification policies and issue receipts.**
   - The store has completion enabled but no verification policies
     (`missing_policies: 7` for all stale `ported` methods). Configure
     `workflow.verification` / completion policy settings, issue receipts for
     the 7 stale methods (6 already implemented and spec-covered; the 7th is
     `CreateModelDeclarations` dynamicRef), rerun `porting stale`, update/complete
     through the CLI, then export the manifest. Imported `ported` rows remain
     legacy decisions until receipts exist.

3. **Review remaining changed/added declarations in feature-sized batches.**
   - Diff baseline: 31 changed `missing` + 52 added declarations in
     [`vendor-diff.json`](../generated/parity/csharp/refresh-v1.32.2-v1.40.0/vendor-diff.json)
     and `proposal.json`. Suggested triage order (verify each against upstream
     tests before starting):
     1. **URL tree/query templates**: changed `GetUrlTemplate` (required
        exploded array query params), `NeedsExplodedExpansion`,
        `GetNodeNamespaceFromPath` / `GetNamespaceFromPath` (`x-ms-kiota-codePath`),
        `DisambiguateStaticSegments`, and description line-terminator cleanup
        (`CleanupDescriptionStripsLineTerminators`,
        `GeneratesExplodedSyntaxForRequiredExplodedArrayQueryParameter`,
        `KeepsExplodedSyntaxForOptionalExplodedArrayQueryParameter`,
        `KeepsRequiredSyntaxForRequiredScalarQueryParameterWithExplode`,
        `GeneratesRequiredScalarAndRequiredExplodedArrayAndOptionalMix`).
     2. **Schema composition/inheritance**: changed
        `OpenApiSchemaExtensions` (`IsSemanticallyMeaningful`, `IsNullOnly`,
        `MergeSingleExclusiveUnionInheritanceOrIntersectionSchemaEntries`,
        `MergeSingleInclusiveUnionInheritanceOrIntersectionSchemaEntries`,
        `FlattenEmptyEntries`) and builder methods
        `CreatePropertiesForModelClass`, `CreateComposedModelDeclaration`,
        `CreateInheritedModelDeclaration`, `CreateCollectionModelDeclaration`;
        upstream tests include single-union inheritance, allOf-via-composed
        property preservation, inline property suffix collisions, and error
        definition inheritance (`UnmarkDerivedErrorDefinitions`).
     3. **Model descriptions / name safety**: `GetModelClassDescription`
        reference-target description tests, `ShortenNameSegment` default 200,
        and `NeutralizeBlockCommentDelimiters` if Crystal doc/comment output
        consumes schema text.
     4. **Remaining changed infrastructure rows** (`OpenApiDocumentDownloadService`,
        `CleanUpInternalState`, `FilterPathsByPatterns`, path segmenters, etc.)
        only after the builder-facing batches above; mark intentional
        divergences where Crystal tooling differs.

4. **Do not reopen deferred items unprompted.**
   - `rpc`/`client` CLI management remains deferred in
     [deferred-cli.md](deferred-cli.md).

## Resume commands

Start with the gates in [`../../AGENTS.md`](../../AGENTS.md), then run:

```bash
make lint
make test
make build
PROJECT=azure make example-projects
PROJECT=local make example-projects
SKILL_DIR="${SKILL_DIR:-$HOME/.config/opencode/skills/porting-parity}"
PORTING_BIN="$(sh "$SKILL_DIR/scripts/resolve.sh")"
"$PORTING_BIN" inventory --config porting.json
"$PORTING_BIN" audit --config porting.json --language csharp
args=()
while IFS= read -r p; do args+=(--include "$p"); done < <(ruby -rjson -e 'puts JSON.parse(File.read("plans/inventory/csharp_baseline.json"))["scope"]["include_paths"]')
"$PORTING_BIN" reconcile --typed --config porting.json --source-language csharp --target-include src "${args[@]}"
```

Do not hand-edit `plans/inventory/csharp_baseline.json`; use `porting update` /
`complete` and `porting export`. Keep `plans/parity.md` within 200 lines /
16,000 bytes and refresh its **Where we are** block after every feature.
