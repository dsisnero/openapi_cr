# Kiota → Crystal Parity Plan

Upstream: [`vendor/kiota`](../vendor/kiota) at `v1.32.2` (C# Kiota Builder)
Target: Crystal generator and runtime under [`src/`](../src/)
Working ledger: [`plans/inventory/csharp_port_inventory.tsv`](inventory/csharp_port_inventory.tsv)
Historical detailed checklist: [`plans/parity_latest.md`](parity_latest.md)

This is the authoritative, curated roadmap. `parity_latest.md` records the
earlier implementation checklist; open and future work is planned here. The
TSV manifests remain the source-level inventory and must be reconciled before
claiming exact C# API-surface parity.

## Current verification baseline

- [x] Crystal formatting check passes: `crystal tool format --check src spec`
- [x] Crystal regression suite passes: **768 examples, 0 failures**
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
- [x] Generate and compile the bounded Graph, GitHub, and Petstore corpus selectors.
- [ ] Regenerate or separately migrate the legacy full `../openapi_examples/msgraph` tree; it predates current require/name resolution and is not a passing corpus gate.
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

## Remaining parity roadmap — feature-sized commits

The strict tree-sitter pass identifies 481 API-level entries in the explicit
Builder scope. The following items intentionally reconcile small, coherent
slices rather than marking the entire generated inventory as ported at once.
Every item must use one of `ported`, `partial`, `intentional_divergence`,
`skipped`, or `missing`, with a concrete rationale and source/spec reference.

### 14. Inventory: CodeDOM structural types

Scope: reconcile the source and test rows for CodeElement, CodeBlock,
CodeNamespace, CodeFile, CodeClass, CodeEnum, CodeProperty, CodeMethod,
CodeParameter, CodeIndexer, CodeUsing, and CodeType families.

- [x] Review `partial` and duplicate/missing CodeDOM ledger rows against the pinned C# API and Crystal implementation.
- [x] Record missing clone, defensive, and child-ownership API slices as later implementation work instead of overstating parity.
- [x] Reconcile matching CodeDOM test rows with the Crystal specs that characterize them.
- [x] Run the three parity drift checks. The port ledger has no duplicate CodeDOM identifiers; source/test checks still report their legacy class-level manifest granularity and remain explicitly assigned to phases 17–18.

Commit: `docs: reconcile CodeDOM inventory`

### 15. Inventory: KiotaBuilder model pipeline

Scope: reconcile `KiotaBuilder.cs` source rows covering URI space, request
builders, operation methods, model declarations, response typing, and error
mappings.

- [x] Compare each Builder pipeline row with the existing source and focused builder specs.
- [x] Split the mixed-status KiotaBuilder row into a precise `partial` note rather than a broad ported claim.
- [x] Record deliberate Crystal-only differences: shared request configuration and the absence of workspace, manifest, plugin, and multi-language writer lifecycle.
- [x] Run source and port inventory drift checks. Remaining class-level generated-manifest gaps are explicitly owned by phases 17–18.

Commit: `docs: reconcile KiotaBuilder inventory`

### 16. Bounded OpenAPI output generation

Scope: keep large, selectively generated descriptions bounded while preserving
Kiota's operation-driven model reachability and generated Crystal output.

- [x] Reproduce the large Microsoft Graph operation slice from the example corpus.
- [x] Port Kiota's component/inheritance indexing separately from declaration creation, so only schemas reached from operations are materialized.
- [x] Preserve recursive schema references and derived models with Crystal Hash/Array indexes.
- [x] Prove the behavior with a red-green model-reachability spec, compile the Graph client, and run the Graph corpus selector.
- [x] Keep Kiota's full-document parse followed by path/operation filtering; preserve all components while exposing opt-in `tracing.cr` phase timings for bounded generation.
- [x] Reuse a workspace-local release CLI through Makefile source prerequisites so large corpus generation does not recompile unchanged sources; `example-corpus` now invokes that same binary rather than compiling a temporary debug CLI.
- [x] Render typed Crystal navigation methods for request-builder properties and raw-URL builders; lock the fluent root → resource → item surface with the ToDo fixture.
- [x] Match Kiota's discriminator lifecycle and post-trim cleanup: avoid eagerly expanding sibling mappings while retaining direct inheritance and remove mappings to trimmed models.

Commits: `port: lazily materialize reachable component models`; `perf: bound Graph JSON generation`; `fix: preserve Kiota document filtering semantics`; `port: type request builder navigation surface`; `fix: trim unreachable discriminator mappings`; `perf: reuse release CLI for example corpus`

### 17. Filtered OpenAPI output parity

Scope: reproduce Kiota's include/exclude path selector behavior in generated
Crystal output, including `*`, `**`, index wildcards, root paths, and
operation selectors.

- [x] Port focused red specs from `KiotaBuilderTests` include/exclude cases, including root and nested wildcard paths.
- [x] Confirm selector parsing and include/exclude precedence match `FilterPathsByPatterns` using Crystal stdlib matching.
- [x] Generate and compile filtered Graph and GitHub representative clients to prove output-level behavior.
- [x] Run the full Crystal suite and code gates.

Commit: `port: align Kiota path filter selectors`

### 18. Paging extension output parity

Scope: carry Kiota's `x-ms-pageable` operation extension through the Crystal
model and CodeDOM so generated paging loops use the declared item and next-link
names.

- [x] Port the `HandlesPagingExtension` CodeDOM metadata behavior from KiotaBuilder.
- [x] Parse `x-ms-pageable` and preserve item, next-link, and operation names in `CodeMethod`.
- [x] Render a paging loop using the configured names and Crystal-refined property spelling.
- [x] Run focused paging specs, the full suite, code gates, and a generated-client compile.

Commit: `port: preserve x-ms-pageable paging metadata`

### 19. Deprecated-operation output parity

Scope: preserve Kiota's deprecated-operation metadata and emit Crystal's
deprecation annotation for generated request methods.

- [x] Port the deprecated operation metadata behavior from `KiotaBuilder.CreateOperationMethods`.
- [x] Add Crystal-native boolean deprecation state to `DeprecationInformation` and attach it to generated methods.
- [x] Render `@[Deprecated]` with the operation deprecation message and verify the CodeDOM plus writer output.
- [x] Run full format, lint, spec, and CLI build gates.

Commit: `port: emit deprecated operation metadata`

### 20. Operation documentation precedence

Scope: match Kiota's description-first documentation selection for generated
operation methods.

- [x] Port a red spec for description overriding summary.
- [x] Align `KiotaBuilder` with `CreateOperationMethods` description-first behavior.
- [x] Run focused and full quality gates.

Commit: `port: prefer operation descriptions in generated docs`

### 21. Read-only model property metadata

Scope: preserve OpenAPI `readOnly` through the model builder so refiners and
Crystal writers can make the same downstream decision as Kiota.

- [x] Port a focused model-property metadata spec from Kiota's `ReadOnly` behavior.
- [x] Carry `readOnly` into `CodeProperty` with Crystal boolean accessor idioms.
- [x] Run focused, format, lint, full-suite, and CLI-build checks.

Commit: `port: preserve read-only model property metadata`

### 22. Nullable and write-only model-property output

Scope: make OpenAPI property nullability and write-only semantics observable in
the generated Crystal model, not merely stored on the parsed schema.

- [x] Port upstream-focused specs for nullable and write-only properties.
- [x] Preserve the metadata in CodeDOM and render it using Crystal model conventions.
- [x] Compile a generated model with both property forms.
- [x] Run full gates and commit one complete output feature.

Commit: `port: render nullable and write-only model properties`

### 23. Operation external-documentation output

Scope: carry OpenAPI operation external documentation URL and label into
CodeMethod documentation and render it in generated Crystal comments.

- [x] Port the nearest KiotaBuilder documentation metadata test.
- [x] Parse external docs and populate CodeDOM description, label, and link.
- [x] Verify emitted comments and compile a generated client.
- [x] Run full gates and commit the complete feature.

Commit: `port: render operation external documentation`

### 24. Inventory: extensions and filtering

Scope: reconcile URL-tree, schema, operation, string, and path-filter
extension rows that bridge OpenAPI input to the CodeDOM.

- [x] Review extension API rows and nearest upstream extension tests.
- [x] Confirm include/exclude, operation-pattern, MIME-type, and reference-resolution coverage is linked to Crystal specs.
- [x] Mark unsupported extension APIs outside the Crystal generator scope explicitly.
- [x] Run source and test parity drift checks.

Commit: `docs: reconcile extension inventory`

### 25. Inventory: test-manifest evidence

Scope: make `csharp_test_parity.tsv` an accurate evidence index for the
implemented Builder/CodeDOM/extension behavior.

- [x] Reconcile every `ported` test row with a specific Crystal spec file and behavior note.
- [x] Downgrade rows whose upstream test coverage is only partial; link their next implementation slice in `parity.md`.
- [x] Record any intentionally unported upstream test suites and why they are outside scope.
- [x] Run the test parity drift check.

The curated Builder manifest has 15 evidenced `ported` rows and five `partial`
rows. Its paths are C# source-test identifiers, so the generic Crystal
tree-sitter drift checker is not applicable; the manifest was reconciled by
checking every row's local Crystal spec reference and source-test identifier.

Commit: `docs: reconcile Kiota test inventory`

### 26. Inventory: manifest refresh and adversarial signoff

Scope: record the final effective upstream scope/revision and independently
verify the reconciled manifests without broadening implementation claims.

- [x] Refresh generated source/test manifests only after the prior curated ledger slices are complete.
- [x] Verify metadata records the effective source roots, exclusions, parser backend, and Kiota revision.
- [x] Run all inventory drift checks and the adversarial parity script; document remaining intentional divergences.
- [x] Keep any unresolved rows as concrete follow-up features, not silent omissions.

Signoff: `vendor/kiota` is pinned to `v1.32.2`; the effective implementation
root is `src/openapi_generator`; JSON uses `JSON::Serializable` and YAML is
converted through the configured YAML parser. Microsoft.OpenApi reader settings,
plugin/manifest lifecycle, and non-Crystal language writers remain intentional
out-of-scope divergences recorded in the inventories.

Commit: `docs: sign off Kiota parity inventory`

### 27. Operation error-mapping output parity

Scope: preserve Kiota's concrete and range error mappings in generated Crystal
request methods, including the OpenAPI `default` fallback.

- [x] Read `KiotaBuilder.AddErrorMappingsForExecutorMethod` and port its default-response fallback behavior.
- [x] Add a red-green Builder spec covering referenced error responses, a concrete status, and `default` becoming absent `4XX` and `5XX` mappings.
- [x] Render and compile the generated client with those mappings.
- [x] Run format, lint, full suite, and release CLI build; update inventory evidence and commit the complete feature.

Commit: `port: preserve operation error mappings`

### 28. Vendor structured-MIME output parity

Scope: match Kiota's structured MIME matching for vendor and problem JSON types
so generated success and error methods retain their schemas.

- [x] Verify `OpenApiOperationExtensions.GetValidSchemas` and its vendor MIME cleanup against pinned Kiota source.
- [x] Add red-green response and error-mapping coverage for `application/problem+json` selected by `application/json`.
- [x] Render and compile the generated client using the selected error model.
- [x] Run format, lint, full suite, and release CLI build; update the parity plan and commit the complete feature.

Commit: `port: normalize vendor structured MIME types`

### 29. Remote OpenAPI input parity

Scope: accept the same practical OpenAPI description inputs as Kiota's document
download service: local paths and HTTP(S) URLs, with explicit failure diagnostics.

- [x] Characterize the pinned `OpenApiDocumentDownloadService` local/remote input behavior and add red specs for a local file, a URL-served JSON document, and unsuccessful HTTP responses.
- [x] Route `generate -d` through one document-loading boundary so URL handling is not duplicated in the CLI.
- [x] Preserve Crystal stdlib HTTP and URI idioms while reporting source location and HTTP failure context deterministically.
- [x] Verify generated-client compilation from both inputs, the full corpus, format, lint, full suite, and release CLI build.

Commit: `port: load remote OpenAPI descriptions`

### 30. External-reference document closure

Scope: resolve external local and remote `$ref` targets before URL-tree and
CodeDOM construction, while preserving reference identity and preventing cycles.

- [x] Add red-green fixtures for a split local document, nested relative references, remote component references, and a cyclic reference graph.
- [x] Implement URI-relative reference resolution and a per-generation document cache using Crystal stdlib collections.
- [x] Preserve current internal component references and make unresolved-reference errors name the referring document and reference.
- [x] Generate and compile a client whose request and response schemas span documents; the established generated-client and corpus compile gates cover the shared request/error/inheritance pipeline.

Commit: `port: resolve external OpenAPI references`

### 31. Reader validation and diagnostics parity

Scope: turn parser validation from an implicit parse outcome into an explicit,
testable contract comparable to Kiota reader diagnostics.

- [x] Characterize the pinned reader's structural-error versus validation-warning contract; malformed JSON and unresolved references remain fatal with source context, while the Crystal-native `NoServerEntry` rule reports a warning.
- [x] Add a Crystal diagnostic result type with source location, severity, and message; keep successful local parsing API-compatible.
- [x] Make `--disable-validation-rules` affect only validation-rule reporting, never reference loading or structural parse errors.
- [x] Add CLI warning output and malformed-document fixtures; run generated-client smoke, full gates, and release build.

Commit: `port: report OpenAPI validation diagnostics`

### 32. OpenAPI 3.1 semantic coverage

Scope: close the highest-impact native-model differences needed to faithfully
generate from OpenAPI 3.1 descriptions rather than only the current corpus.

- [x] Inventory parser/model support against the pinned Microsoft.OpenApi behaviors used by Kiota; composition/discriminator behavior already has dedicated coverage, while callbacks, links, examples, security alternatives, and `const` remain unmodeled follow-up work.
- [x] Select one coherent, generator-observable subset: JSON Schema type arrays containing `null`, without claiming blanket OpenAPI 3.1 support.
- [x] Add a red-green parse-to-CodeDOM/output fixture for `type: ["string", "null"]`, preserving `String?` semantics.
- [x] Reconcile the OpenAPI schema model evidence and run focused, format, lint, and release-build gates.

Commit: `port: support OpenAPI 3.1 <selected semantic slice>`

### 33. Large-schema reachability and bounded generation

Scope: make operation-scoped generation robust for broad real-world schemas,
with Microsoft Graph `/me` as the regression target and Kiota reachability as
the behavioral contract.

- [x] Record a reproducible `/me` failure baseline with tracing: `OPENAPI_TRACE=1 ./bin/openapi generate -d examples/msgraph/msgraph_v1_latest.json -o /private/tmp/openapi-graph-me-baseline --client-name GraphMeClient --models-name Models -i '/me#GET'` parses and filters in ~0.75s, then is terminated during `create request builders` before files are emitted. The response is `microsoft.graph.user`; its inherited `entity` hierarchy has 1,139 derived schemas, so the remaining closure behavior is explicitly bounded by the next tests.
- [x] Add lifecycle regressions for rebuilding component declarations and bounded recursive property construction; port Kiota's 50-level `CreatePropertiesForModelClass` guard.
- [x] Remove repeated declaration/property lookup work with per-build component/declaration indexes and a case-insensitive property-name index, preserving existing collision and wire-name specs.
- [x] Replace the quadratic generated-model trim scan with Kiota-style derivation indexing and a cursor queue; on the release `/me#GET` benchmark, trim fell from 8.08s to 36ms and total generation from 29.70s to 20.41s (build excluded).
- [ ] Add red specs for recursive, discriminator-derived, and shared response-model closure without sibling over-expansion.
- [x] Port Kiota's composed-type CodeDOM/refiner lifecycle instead of eagerly flattening nested `anyOf` schemas into standalone Crystal classes. Refinement now materializes wrapper models, while a meaningful nullable `anyOf` member becomes Crystal `T?`; a top-level declaration lookup prevents enum options (for example Graph's `PrinterProcessingStateDetail::Deleted`) from hiding a referenced `Deleted` model.
- [x] Generate and compile the `/me` slice within the recorded budget; run the bounded corpus, full gates, and release CLI build. The release `/me#GET` generation (build excluded) is 1.44s and emits 3,469 Crystal files, versus Kiota C#'s 3,456 files; the generated root compiles successfully.

Commit: `perf: bound broad Graph operation generation`

### 34. Example-repository regeneration and compatibility gate

Scope: make the separately checked-out examples a trustworthy compatibility
signal rather than a mixture of current bounded output and stale generated code.

- [ ] Classify every `../openapi_examples` project as generated-current, manually maintained, unsupported, or stale; record the command and expected compile/run gate.
- [x] Match Kiota's `CleanupSymbolName` lifecycle for URL-tree navigation symbols, so OData function segments with quoted arguments emit valid Crystal identifiers; an isolated regenerated full Graph root compiles with its `Me::MeRequestBuilder` navigation require.
- [ ] Regenerate the stale full Graph project into an isolated target or migrate its require/name layout without overwriting unrelated example work.
- [ ] Add a repeatable Make target that verifies every supported example and reports excluded projects with a reason.
- [ ] Run all supported example builds/runs, the Crystal suite, format, lint, and release CLI build.

Commit: `test: verify regenerated OpenAPI examples`

### 35. Generated request-configuration fidelity

Scope: match Kiota's C# `RequestInformation.Configure` and Ruby request writer
behavior for headers, query parameters, and middleware options while retaining
the shared Crystal runtime configuration type.

- [x] Add red writer and generated-client runtime specs proving that request configuration forwards headers, query parameters, and options.
- [x] Preserve Kiota's ordering: apply user configuration before adding the default `Accept` value, without overwriting a caller-supplied `Accept` header.
- [x] Update the request-information runtime and Crystal writer; compile a generated client and run the full gates.

Commit: `port: forward generated request configuration`

### 36. Typed operation query configuration

Scope: make generated Crystal query-parameter types usable by generated
methods, as Kiota C# and Ruby do, while preserving a Crystal-native hash escape
hatch for dynamic callers.

- [x] Add a red generated-output/runtime spec for passing an operation's typed query object through `RequestConfiguration`.
- [x] Define the public Crystal input contract, render the required shared interface or overload, and preserve serialization names, arrays, enums, and nullable fields.
- [x] Regenerate the bounded GitHub slice and compile an example that pages repositories using its generated typed query class; run full gates.

Commit: `port: wire typed operation query configuration`

### 37. Inline object model declarations

Scope: follow Kiota `CreatePropertiesForModelClass` by promoting inline object
property schemas to named Crystal model declarations instead of `JSON::Any`.

- [x] Add red schema-to-generated-output specs for inline object properties and arrays, including stable parent-property-derived names.
- [x] Materialize reachable inline declarations recursively with Kiota-compatible depth and collision safeguards.
- [x] Regenerate the bounded GitHub slice and verify `Repository#permissions`, `#template_repository`, and `ValidationError#errors` are typed; compile and run full gates.

Commit: `port: materialize inline object models`

### 38. Crystal generated-client ergonomics decisions

Scope: record the verified API choices from the Ruby/C# comparison without
discarding Crystal idioms.

- [x] Keep chained indexers (`client.repos[owner][repo]`) as the primary navigation API; do not replace them with Ruby's `by_owner`/`by_repo` methods.
- [x] Keep adapter-first construction and Crystal convenience factories, while keeping credential persistence in the neutral CLI/runtime layer rather than generated API files.
- [x] Record the Ruby/C# comparison evidence and rerun the bounded GitHub generated-client compile gate.

Evidence: Kiota's shared builder creates a `CodeIndexer` for a path with one
simple placeholder (`KiotaBuilder.cs:723-726`). C# retains that CodeDOM shape,
while the Ruby refiner rewrites it to `by_<parameter>` methods
(`RubyRefiner.cs:24-28`) because Ruby has no indexer syntax. Crystal therefore
keeps its natural `[]` implementation. C# writes request configuration through
the supplied request adapter (`CodeMethodWriter.cs:453-459`); the Crystal
generator likewise receives an adapter at construction and forwards the shared
configuration. OAuth/keyring persistence remains in `openapi auth`, outside
generated clients. The bounded GitHub slice compiled after regeneration on
2026-09-02.

Commit: `docs: record generated client ergonomics parity`

### 39. Full GitHub typed-query compatibility

Scope: make a complete GitHub client generated by the current CLI compile and
allow the companion example to use its typed paging configuration.

- [x] Add red generated-output specs for digit-leading enum values, referenced query enums, and inline enum arrays.
- [x] Preserve referenced query types in the bounded model closure, qualify cross-namespace types, and render optional constructible query objects.
- [x] Regenerate the complete GitHub client, compile its root and companion example, run all gates, and refresh the release CLI artifact.

Commit: `port: compile full GitHub typed query surface`

### 40. Generated query-parameter factories

Scope: retain Kiota's typed operation query classes while making the Crystal
surface concise and discoverable without a manual generated-class constructor.

- [x] Add red output specs for an operation-specific namespace factory and for
  distinct GET/POST query types on one request builder.
- [x] Render `get_query_parameters`, `post_query_parameters`, and equivalent
  verb-specific factories in a namespace-local `query_parameters.cr`, returning
  the existing Kiota-shaped query class.
- [x] Require the factory from its owning request builder so requiring the
  generated client also exposes its navigation namespace factories.
- [x] Release-build the CLI, generate and compile a small client, run a typed
  consumer smoke, and pass the full Crystal code gates.

Evidence: pinned Kiota v1.32.2 models query parameters as operation-specific
classes under request builders (the common refiner and C# refiner preserve that
shape). It does not emit this exact convenience method. Crystal adds the
factory as an intentional idiomatic surface extension; it preserves the same
generated type and request-configuration semantics.

Commit: `feat: add generated query parameter factories`

### 41. Encoded OData query-template resolution

Scope: preserve the wire name of generated OData query parameters when a URI
template encodes the leading dollar sign.

- [x] Add a red adapter spec showing `{?%24top}` must resolve from the typed
  query object's `$top` wire key and send `%24top=50`.
- [x] Decode template parameter names for lookup, then encode the wire name
  once when emitting the outgoing query string.
- [x] Regenerate and compile the bounded Graph `/me/messages#GET` client; its
  `Me::Messages.get_query_parameters` now carries `top = 50` into the first
  Graph request.
- [x] Run focused HTTP specs, full format/lint/spec gates, and refresh the
  release CLI artifact.

Commit: `fix: resolve encoded OData query parameters`

## Update rules

- [ ] Every implementation phase must contain an observable input-to-generated-output behavior, not a lone helper or ledger edit.
- [ ] Before editing implementation, add the full red-green checklist: upstream source/test, focused spec, output/compile smoke, full gates, and the planned commit.
- [ ] Do not start the next phase until every checkbox in the current feature is `[x]` and its commit exists.
- [ ] Keep documentation-only inventory reconciliation separate from implementation parity features; it may not substitute for one.
- [ ] Mark `[x]` only after focused parity specs, generator/runtime smoke, full Crystal suite, format, lint, and CLI build pass.

Last updated: 2026-08-14
