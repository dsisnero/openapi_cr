# Reachability Closure Residual

Status: completed snapshot (2026-12-20). Live handoff: [parity.md](../parity.md).
This page records the remaining Feature 33 red specs and discriminator-closure
fix.

## Specs added

In `spec/extensions/kiota_builder_spec.cr` under `Model trimming`:

- **Recursive response-model closure** — `NodeA -> NodeB -> NodeA` materializes
  both declarations with typed recursive properties and trims the unrelated
  `Unused` schema.
- **Discriminator-mapped derived closure** — a response to `DirectoryObject`
  with an explicit discriminator mapping to `User` materializes `User` and its
  `SharedPerson` dependency, keeps only the mapped discriminator entry, and
  trims the unmapped `Group` sibling plus its `UnmappedResource` dependency.
- **Shared response-model closure** — two operations (`Person`, `Team`) sharing
  `SharedContext` retain the shared recursive declaration and its derived
  `DerivedContext` once, without retaining an unrelated sibling.

The discriminator spec was red before the implementation fix (`Group` and its
`UnmappedResource` dependency were materialized). The recursive and shared
specs characterize existing closure behavior.

## Fix

`KiotaBuilder#materialize_derived_models` now respects an explicit
discriminator mapping on the parent component schema:

- Build a class-name index of component schemas during component indexing.
- When the parent has a non-empty discriminator mapping, materialize only
  mapped descendants (checked against the transitive derived-schema set).
- Fall back to the existing derived-schema expansion when no explicit mapping
  is present, preserving Kiota's default inheritance mapping behavior.

## Verification

- Focused: `crystal spec spec/extensions/kiota_builder_spec.cr -e "Model trimming"`
  — 8 examples, 0 failures.
- Full suite: `make test` — 810 examples, 0 failures, 0 errors, 0 pending.
- `make format`, `make lint`, `make example-corpus`, `make build` — pass.
- `porting inventory` and `porting audit --language csharp` — ok (745 rows).
