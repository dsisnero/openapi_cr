# Parity Plan

Upstream: `vendor/kiota` (tag v1.32.2) — C# Kiota Builder
Target: Crystal (`src/openapi_cr/`)
Generated manifests: `plans/inventory/csharp_source_parity.tsv`, `plans/inventory/csharp_test_parity.tsv`
Working ledger: `plans/inventory/csharp_port_inventory.tsv`

---

## Pending Work

### CLI Commands

Kiota parity: all commands except `--language` option (Crystal-only port).

| Command | Status | Notes |
|---|---|---|
| `generate` | ✓ | `-d`, `-o`, `-c`, `--models-name`, `--co`, `-i`, `-e`, `--backing-store` |
| `show` | ✓ basic | `-d`; missing `-a`, `-k`, `--m-d`, `-i`, `-e` |
| `search` | — | Search term + `-k`; searches API registries |
| `download` | ✓ | URL + `-o`; downloads OpenAPI descriptions |
| `login` | — | `github device`, `github pat --pat` |
| `logout` | — | `github` |
| `info` | ✓ | `--json`; version, language (Crystal), dependencies |
| `update` | — | `-o`, `--co`; needs lock file support |
| `rpc` | maybe | JSON-RPC server mode |
| `client` | — | `add`, `remove`, `edit`, `generate` (preview) |

Generate options missing: `--type-access-modifier`, `--exclude-backward-compatible`, `--additional-data`, `--disable-validation-rules`, `--structured-mime-types`, `--manifest`

### Serde Library (lib/serde) — done

- [x] All 6 format serializers + deserializers (JSON, XML, YAML, Text, Form, Multipart)
- [x] `Serde::Auto` macro (serialize, deserialize, from_json/xml/yaml, to_json/yaml)
- [x] `Serde::Registry` (content-type → factory)
- [x] `@[Serde::Field]` annotation (key, ignore)
- [x] IO streaming + zero-alloc nesting + pull-parser fast paths
- [x] Stdlib-compatible: `to_json(JSON::Builder)`, `to_yaml(YAML::Nodes::Builder)`

### Adapter — done

- [x] serde_registry on adapter + content-type dispatch
- [x] serializer_for/deserializer_for convenience methods
- [x] Built-in type extensions (String, Int32, Bool, etc.)

### Code Generator — done

- [x] Emits `include Serde::Auto`
- [x] Body serialization delegates to Serde::Auto#to_json
- [ ] Discriminator support (`use_json_discriminator` → Serde::Auto)

---

## 1. CodeDOM Foundation — completed

- [x] `CodeElement`, `CodeTerminal`, `CodeTerminalWithKind`, `CodeBlock`, `ProprietableBlock`
- [x] `IProprietableBlock`, `ProprietableBlockDeclaration`

## 2. CodeDOM Enums — completed

- [x] `AccessModifier`, `CodeClassKind`, `CodeMethodKind`, `CodePropertyKind`, `CodeParameterKind`
- [x] `CodeInterfaceKind`, `CodeConstantKind`, `CodeTypeCollectionKind`, `HttpMethod`

## 3. CodeDOM Interfaces / Mixins — completed

- [x] `ICodeElement`, `IBlock`, `IDocumentedElement`, `IDeprecableElement`
- [x] `IAccessibleElement`, `IAlternativeName`, `ITypeDefinition`, `IDiscriminatorInformationHolder`

## 4. CodeDOM Core Types — completed

- [x] `CodeNamespace`, `CodeClass`, `CodeEnum`, `CodeEnumOption`, `CodeMethod`, `CodeProperty`, `CodeParameter`, `CodeFile`

## 5. CodeDOM Advanced Types — completed

- [x] `CodeInterface`, `CodeFunction`, `CodeConstant`, `CodeIndexer`

## 6. CodeDOM Type System — completed

- [x] `CodeTypeBase`, `CodeComposedTypeBase`, `CodeType`, `CodeUnionType`, `CodeIntersectionType`

## 7. CodeDOM Utilities — completed

- [x] `CodeUsing`, `CodeDocumentation`, `DiscriminatorInformation`, `DeprecationInformation`, `NamespaceDifferentialTracker`

## 8. OpenAPI Extensions — completed

- [x] `OpenApiUrlTreeNodeExtensions`, `OpenApiSchemaExtensions`, `OpenApiDocumentExtensions`, `OpenApiOperationExtensions`

## 9. Core Pipeline — completed

- [x] `KiotaBuilder` — CreateUriSpace, CreateSourceModel, CreateRequestBuilderClass
- [x] `OpenApiDocumentDownloadService` — load_from_file

## 10. Path Segmenters — completed

- [x] `IPathSegmenter`, `CommonPathSegmenter`

## 11. OpenAPI Native Model — completed

- [x] All OpenAPI types, JSON/YAML deserialization

## 12. Code Generator — completed

- [x] `LanguageWriter`, `PropertyWriter`, `MethodWriter`, `ConstructorWriter`, `ClassWriter`, `CodeRenderer`
- [x] Runtime abstractions: `RequestAdapter`, `RequestInfo`, `AuthenticationProvider`, `StdlibRequestAdapter`
- [x] CLI with `clip` — `generate` + `show` commands

## 13. CLI

| Feature | Status |
|---|---|
| `generate` | ✓ |
| `show` | ✓ basic |
| `search` | — |
| `download` | — |
| `login` | — |
| `logout` | — |
| `info` | — |
| `update` | — |
| `rpc` | maybe |
| `client` | — |

## 14. BackingStore — done

All runtime abstractions, code generation, verification specs complete.

## 15. Auth & Token Store — done

`AuthenticationProvider`, `ApiKey`, `BearerToken`, `OAuth2`, `CachingAccessTokenProvider`, `XdgTokenStore`, `AllowedHostsValidator`.

## 16. Serialization Formats — done (via serde)

Replaced kiota's `ISerializationWriter`/`IParseNode` with serde library at `lib/serde/`.

| Format | Serialize | Deserialize |
|---|---|---|
| JSON | ✓ | ✓ |
| XML | ✓ | ✓ |
| YAML | ✓ | ✓ |
| Text | ✓ | ✓ |
| Form | ✓ | ✓ |
| Multipart | ✓ | ✓ |

## 17. API Client Configuration — done

CLI flags + serde Registry handle content-type negotiation at runtime.

## Status

| Feature | Status |
|---|---|
| 1. CodeDOM Foundation | completed |
| 2. CodeDOM Enums | completed |
| 3. CodeDOM Interfaces / Mixins | completed |
| 4. CodeDOM Core Types | completed |
| 5. CodeDOM Advanced Types | completed |
| 6. CodeDOM Type System | completed |
| 7. CodeDOM Utilities | completed |
| 8. OpenAPI Extensions | completed |
| 9. Core Pipeline | completed |
| 10. Path Segmenters | completed |
| 11. OpenAPI Native Model | completed |
| 12. Code Generator | completed |
| 13. CLI | **partial** (generate ✓, show ✓, 7 commands pending) |
| 14. BackingStore | done |
| 15. Auth & Token Store | completed |
| 16. Serialization Formats | done (via serde) |
| 17. API Client Configuration | done |

**46/46 source items ported. 543 specs passing (100 serde, 443 openapi_cr).**

Last updated: 2026-06-16
