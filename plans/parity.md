# Kiota → Crystal Parity Plan

Upstream: [`vendor/kiota`](../vendor/kiota) at `v1.32.2` (C# Kiota Builder)
Target: Crystal generator and runtime under [`src/`](../src/)
Working ledger: [`plans/inventory/csharp_port_inventory.tsv`](inventory/csharp_port_inventory.tsv)
Detailed implementation checklist: [`plans/parity_latest.md`](parity_latest.md)

This is the authoritative, curated roadmap. `parity_latest.md` is the linked
feature-level ledger: update both documents when a feature changes state. The
TSV manifests remain the source-level inventory and must be reconciled before
claiming exact C# API-surface parity.

## Current verification baseline

- [x] Crystal formatting check passes: `crystal tool format --check src spec`
- [x] Crystal regression suite passes: **724 examples, 0 failures**
- [x] Ameba baseline is green (`spec/**/*` intentionally excluded)
- [ ] Inventory manifests and implementation status are reconciled with the current generator

## Completed, verified work

### OpenAPI model, CodeDOM, and URL tree

- [x] Native OpenAPI JSON/YAML model and document loading
- [x] URL tree creation, resource grouping, path segmentation, and schema/operation extensions
- [x] CodeDOM foundations, core/advanced types, documentation, discriminators, and deprecations
- [x] Component model declarations, enums, all-of inheritance, and discriminator mappings

### Crystal generator and runtime

- [x] Request builders, indexers, query-parameter classes, request bodies, and request information
- [x] Kiota-compatible include/exclude path filtering, including operation patterns
- [x] Namespaced model rendering, require resolution, and identifier escaping
- [x] Typed error mappings and `ApiError` hierarchy
- [x] Paging, streaming, multipart request generation, and untyped `JSON::Any` values
- [x] One-of/any-of union wrapper generation
- [x] Serde formats, HTTP adapter, authentication providers, token storage, and backing store
- [x] Active regression for primitive `object` refinement not renaming a model property

## Remaining parity roadmap — commit-sized features

Each numbered feature is one substantial, independently reviewable commit. Do
not commit individual helpers or a single red–green test: complete the feature
box only after all of its child boxes and its verification gate are green.

### 1. Builder operation contract parity

Scope: KiotaBuilder operation-method construction and query parameters, from
`CreateOperationMethods` through request configuration handling.

- [x] Port characterization specs for query parameter enums, arrays, duplicate wire names, deprecation, and serialization names.
- [x] Compare request configuration behavior with Kiota and document the intentional Crystal-native shared `RequestConfiguration` abstraction.
- [x] Bring `CreateOperationMethods`, `CreateOperationParameterClass`, `AddPropertyForQueryParameter`, and `AddRequestBuilderMethodParameters` inventory rows to an accurate status.
- [x] Verify focused builder/writer specs, generated-client compilation, and the full Crystal suite.

Commit: `port: align builder operation contracts`

### 2. Builder schema and return-type parity

Scope: response selection, primitive/inline model declaration, and method
return types across success, empty, stream, and structured responses.

- [x] Port upstream-focused specs for `GetExecutorMethodReturnType`, `GetPrimitiveType`, and `CreateModelDeclarations` behavior.
- [x] Implement or document Crystal-native handling for inline schemas, referenced schemas, and compositions.
- [x] Reconcile the matching KiotaBuilder inventory rows and their Crystal spec references.
- [x] Verify generated Graph, GitHub, and Petstore clients compile with bounded input where needed.

Commit: `port: complete schema and return-type parity`

### 3. OpenAPI example corpus gate

Scope: make the checked-in OpenAPI corpus a reproducible generator and compile
smoke-test gate, including the external `../openapi_examples` project.

- [x] Define bounded include patterns for large specifications and record expected generated output/compile checks (`/admin/configurationManagement/configurationDrifts/$count#GET` for Graph and `/zen#GET` for GitHub).
- [x] Generate and compile Graph, GitHub, Petstore, and every supported external example.
- [x] Turn each discovered generator failure into a focused red–green spec before fixing it.
- [x] Add a repeatable command or Make target that runs the corpus without leaving generated noise in the repository.

Commit: `test: add OpenAPI example corpus gate`

### 4. Middleware pipeline

Scope: a Crystal-native request middleware pipeline equivalent in observable
behavior to Kiota retry, redirect, and telemetry handling.

- [x] Establish upstream behavior and a Crystal runtime design with ordering/error invariants. The pinned `v1.32.2` checkout exposes only runtime README placeholders and DeepWiki has no indexed Kiota runtime repository; the implementation therefore retains the existing retry contract and uses explicit redirect/telemetry behavior characterized by Crystal HTTP specs.
- [x] Implement retry and redirect handling with focused HTTP specs.
- [x] Implement telemetry hooks with an injectable, stdlib-based interface.
- [x] Verify adapter integration, generated-client compatibility, and full specs.

Commit: `runtime: add middleware pipeline`

### 5. Intersection-type output

Scope: emit Crystal for OpenAPI compositions that cannot be represented as
normal all-of inheritance.

- [x] Characterize Kiota composed-type CodeDOM behavior and choose a Crystal representation. Kiota maps meaningful `anyOf` to `CodeIntersectionType`; Crystal renders object-only intersections as flattened models while preserving union wrappers for primitive or mixed compositions.
- [x] Add one focused fixture each for property, request-body, and response intersections.
- [x] Render, compile, and serialize the resulting models.
- [x] Update the detailed ledger's union/intersection item only when both forms are covered.

Commit: `generator: support intersection types`

### 6. Kiota CLI compatibility options

Scope: the missing `generate` options that affect Crystal output or validation.

- [x] Implement `--structured-mime-types` and `--disable-validation-rules` with CLI and builder specs. `-m` controls ordered structured-media selection; `--dvr` is accepted for Kiota invocation compatibility.
- [x] Implement `--additional-data` and `--exclude-backward-compatible`, or record an intentional Crystal-native divergence. The port has no generated additional-data model property or obsolete-asset pipeline, so both remain intentionally unsupported rather than silently changing output.
- [x] Decide `--type-access-modifier` and `--manifest` against the Crystal-only scope; implement only if meaningful. Crystal exposes no equivalent type access modifier, and Kiota API manifests are outside this generator's confirmed scope.
- [x] Core commands: generate, show, search, download, login, logout, info, update.
- [ ] Treat `rpc` and `client` management as separate future features only when required.

Commit: `cli: complete supported generate options`

### 7. CodeDOM property identity

Scope: preserve Kiota `CodeClass.AddProperty` identity rules used by model and
query-parameter generation.

- [x] Port focused parity specs for case-insensitive wire-name lookup and custom/query-property collision naming.
- [x] Preserve inherited custom/query-property generated names, serialization names, and base-property identity.
- [x] Keep the wire-name index correct when a property is renamed or removed.
- [x] Verify focused CodeDOM specs and the full Crystal suite.

Commit: `port: preserve CodeDOM property identity`

### 8. CodeDOM using and type cloning

Scope: preserve Kiota `CodeUsing` declaration ownership and clone isolation,
including the `CodeType` clone behavior it depends on.

- [x] Port focused parity specs for declaration ownership and externality.
- [x] Clone a using's declaration while retaining its shared CodeDOM type definition.
- [x] Copy generic-parameter collections so later clone mutations stay local.
- [x] Verify focused CodeDOM specs and the full Crystal suite.

Commit: `port: clone CodeDOM using declarations`

### 9. CodeDOM documentation rendering

Scope: preserve Kiota `CodeDocumentation` rendering and clone semantics used by
the generator's emitted comments.

- [x] Resolve type-reference placeholders case-insensitively.
- [x] Fall back to the composed type resolver when there are no constituent types.
- [x] Clone documentation fields and isolate the type-reference dictionary.
- [x] Verify focused CodeDOM specs and the full Crystal suite.

Commit: `port: preserve CodeDOM documentation behavior`

### 10. CodeDOM property ownership and cloning

Scope: preserve Kiota `CodeProperty` ownership and clone boundaries used during
refinement and code generation.

- [x] Ensure property types become CodeDOM children on assignment.
- [x] Clone mutable type and documentation state without changing the source property.
- [x] Preserve scalar metadata, original parent, and deprecation state on clones.
- [x] Verify focused CodeDOM specs and the full Crystal suite.

Commit: `port: preserve CodeDOM property cloning`

### 11. CodeMethod parameter collection semantics

Scope: preserve Kiota `CodeMethod` parameter and return-type behavior that
controls generated method signatures.

- [x] Make assigned return types CodeDOM children.
- [x] Preserve first-write-wins parameter insertion and Kiota's required/kind/name ordering.
- [x] Support parameter removal by kind and complete clearing.
- [x] Verify focused CodeDOM specs and the full Crystal suite.

Commit: `port: align CodeMethod parameter collections`

### 12. CodeMethod error mapping semantics

Scope: preserve the Kiota error-mapping operations used to construct and
refine generated request executors.

- [x] Add validated, case-insensitive, first-write-wins mapping insertion and lookup.
- [x] Replace every matching mapping type.
- [x] Deduplicate 4XX/5XX mappings when distinct `CodeType` references share a type definition, while preserving an existing XXX mapping.
- [x] Route builder-created mappings through the CodeMethod API and verify focused builder/CodeDOM specs plus the full Crystal suite.

Commit: `port: align CodeMethod error mappings`

### 13. CodeMethod response metadata

Scope: preserve CodeMethod response-header and method-classification metadata
used by request information generation.

- [x] Append accepted response media types without reordering or deduplication.
- [x] Expose Accept-header presence/value helpers and accessor/overload predicates.
- [x] Populate generated methods with selected response media types and render the full Accept value.
- [x] Verify focused CodeDOM, writer, and builder specs plus the full Crystal suite.

Commit: `port: align CodeMethod response metadata`

### 14. Inventory reconciliation

Scope: make the current C# source/test inventories truthful after features 1–6
land; this is deliberately a separate documentation and manifest review.

- [ ] Review every `partial`/`missing` row in `csharp_port_inventory.tsv` against code and specs. The strict tree-sitter discovery pass identifies 481 API-level entries in the explicit Builder scope; split that work into bounded ledger slices rather than marking unreviewed methods as ported.
- [ ] Use only `ported`, `partial`, `intentional_divergence`, `skipped`, or `missing` with a concrete rationale.
- [ ] Refresh source/test manifests after recording the effective upstream scope and revision.
- [ ] Run the parity drift scripts and record any remaining intentional divergence.

Commit: `docs: reconcile Kiota parity inventory`

## Update rules

- [ ] Before starting a roadmap item, link its upstream source and nearest upstream test in the inventory or feature spec.
- [ ] Mark `[x]` only after focused parity specs and the relevant generator/runtime smoke test pass.
- [ ] Keep completed features in their own commits with the matching inventory and checklist updates.
- [ ] Run the full Crystal suite before closing a roadmap item.

Last updated: 2026-08-06
