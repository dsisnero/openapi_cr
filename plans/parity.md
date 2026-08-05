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
- [x] Crystal regression suite passes: **707 examples, 0 failures**
- [ ] Ameba baseline is green (currently has pre-existing findings; do not add new ones)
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

## Remaining parity roadmap

### 1. Reconcile the upstream inventory

- [ ] Review every `partial`/`missing` row in `csharp_port_inventory.tsv` against current code and tests.
- [ ] Split rows into: ported, partial, intentional Crystal-native divergence, or out of scope.
- [ ] Refresh source/test manifests only after recording the effective upstream scope and revision.

### 2. Finish exact Kiota Builder behavior where Crystal currently uses a native abstraction

- [ ] Characterize and document operation request-configuration differences: Crystal uses the shared runtime `RequestConfiguration` rather than Kiota's per-operation configuration CodeDOM classes.
- [ ] Port or explicitly document query-parameter enum, duplicate-wire-name, deprecation, and serialization edge cases.
- [ ] Compare executor return-type selection and inline-model declaration behavior with the upstream tests.
- [ ] Add parity specs before each implementation change (red–green only).

### 3. Complete generated-client feature gaps

- [ ] Middleware pipeline parity (retry, redirect, telemetry) or an explicit Crystal-native runtime design and test matrix.
- [ ] Intersection-type output for OpenAPI compositions that cannot be represented as normal all-of inheritance.
- [ ] Compile and smoke-test every supported `../openapi_examples` description using bounded include patterns for very large documents.

### 4. CLI compatibility

- [x] Core commands: generate, show, search, download, login, logout, info, update
- [ ] Kiota generate options: `--type-access-modifier`, `--exclude-backward-compatible`, `--additional-data`, `--disable-validation-rules`, `--structured-mime-types`, and `--manifest`
- [ ] `rpc` mode (only if it becomes required for the Crystal scope)
- [ ] `client` management commands and lock-file behavior (only if it becomes required for the Crystal scope)

## Update rules

- [ ] Before starting a roadmap item, link its upstream source and nearest upstream test in the inventory or feature spec.
- [ ] Mark `[x]` only after focused parity specs and the relevant generator/runtime smoke test pass.
- [ ] Keep completed features in their own commits with the matching inventory and checklist updates.
- [ ] Run the full Crystal suite before closing a roadmap item.

Last updated: 2026-08-05
