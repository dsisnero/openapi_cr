# Agent Engineering Guide

## Project Overview

This repository is a Crystal port of [microsoft/kiota](https://github.com/microsoft/kiota), focusing on the OpenAPI parser/reader, resource grouping, and pre-codegen CodeDOM AST. The target is Crystal-only code generation from OpenAPI descriptions.

## Upstream Source of Truth

The upstream source is pinned as a git submodule at `vendor/kiota` (tag `v1.32.2`).

**Upstream behavior is the source of truth.** Port behavior first, then express it with Crystal idioms.

Key upstream locations:
- `vendor/kiota/src/Kiota.Builder/CodeDOM/` — The pre-codegen AST (CodeNamespace, CodeClass, CodeMethod, CodeProperty, CodeType, etc.)
- `vendor/kiota/src/Kiota.Builder/Extensions/OpenApiUrlTreeNodeExtensions.cs` — URL tree / resource grouping
- `vendor/kiota/src/Kiota.Builder/Extensions/OpenApiSchemaExtensions.cs` — Schema manipulation
- `vendor/kiota/src/Kiota.Builder/KiotaBuilder.cs` — Core pipeline (CreateUriSpace, CreateSourceModel)
- `vendor/kiota/tests/Kiota.Builder.Tests/` — Upstream test suite

## Upstream Dependency Mapping

Kiota (C#) depends on the `Microsoft.OpenApi` NuGet package for the OpenAPI model and URL tree. In Crystal, these are replaced by:

| C# (Microsoft.OpenApi) | Crystal Replacement |
|---|---|
| `OpenApiDocument` | Native Crystal model (src/openapi_cr/model/) |
| `OpenApiSchema` | Native Crystal model |
| `OpenApiPathItem` | Native Crystal model |
| `OpenApiOperation` | Native Crystal model |
| `OpenApiUrlTreeNode` | Ported implementation |
| JSON parsing | Crystal stdlib `JSON` |
| YAML parsing | Crystal shard for YAML |

## Scope

Porting scope (as confirmed):
1. OpenAPI parser/reader — Load and parse OpenAPI JSON/YAML into a Crystal model
2. Resource grouping — Build URL tree from path items, deduplicate, create namespace hierarchy
3. CodeDOM AST — The complete pre-codegen abstract syntax tree (CodeNamespace, CodeClass, CodeMethod, CodeProperty, CodeType, CodeParameter, CodeEnum, etc.)
4. Crystal-only — No language-specific refiners or writers beyond what's needed for Crystal codegen

**Out of scope:**
- Language-specific refiners/writers for C#, Java, Go, Python, etc.
- HTTP client generation
- VSCode extension
- Plugin/API Manifest support (until needed)

## Quality Gates

```bash
make format    # crystal tool format --check src spec
make lint      # ameba src spec
make test      # crystal spec
```

## Porting Workflow

1. **Inventory-first**: All porting work must be tracked in `plans/inventory/` manifests
2. **Behavior faithfulness**: Preserve upstream semantics exactly (parameter order, edge cases, error behavior)
3. **Test parity**: Port upstream tests as Crystal specs early in the process
4. **Continuous verification**: Run quality gates frequently during development

## Language Mapping (C# → Crystal)

| C# | Crystal |
|---|---|
| `class` | `class` |
| `interface` | `module` with abstract methods |
| `enum` | `enum` |
| `record` / `struct` | `struct` |
| `abstract class` | `abstract class` or `module` |
| `virtual` / `override` | method override |
| `List<T>` | `Array(T)` |
| `Dictionary<K,V>` | `Hash(K, V)` |
| `IEnumerable<T>` | `Enumerable(T)` or `Array(T)` |
| `string` | `String` |
| `int` | `Int32` |
| `long` | `Int64` |
| `bool` | `Bool` |
| `double` | `Float64` |
| `decimal` | `Float64` (approximate) |
| `DateTimeOffset` | `Time` |
| `Uri` | `URI` (stdlib) |
| `async/await / Task<T>` | `Channel(T)` / fibers |
| `null` / `nullable` | `nil` / `Nil` |
| `Action<T>` / `Func<T,R>` | `Proc(T, R)` / block |
| `where T : class` | generic type restrictions |
| `nameof()` | Macro or string literal |

## Common Patterns

- Use `Bytes` (`Slice(UInt8)`) for binary data, not `String`
- Preserve numeric types explicitly where behavior depends on signedness/range
- Map C# `Dictionary<K, V>` to Crystal `Hash(K, V)`
- Map C# `List<T>` to Crystal `Array(T)`
- Map C# `HashSet<T>` to Crystal `Set(T)`
- Use `JSON::Serializable` and `YAML::Serializable` for model types
- Prefer composition over inheritance where C# uses multiple interface inheritance

## Completion Criteria

A ported unit is complete when:

1. API surface is translated and wired
2. Relevant upstream tests are ported as Crystal specs
3. Crystal quality gates pass (`format`, `ameba`, `spec`)
4. Parity outputs/fixtures match upstream expectations
5. Cross-language parity checks pass
6. Documentation reflects completion status and any unavoidable deviations
