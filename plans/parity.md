# Parity Plan

Upstream: `vendor/kiota` (tag v1.32.2) — C# Kiota Builder
Target: Crystal (`src/openapi_cr/`)
Generated manifests: `plans/inventory/csharp_source_parity.tsv`, `plans/inventory/csharp_test_parity.tsv`
Working ledger: `plans/inventory/csharp_port_inventory.tsv`

---

## Pending Work

### Serde Library (lib/serde) — built 2026-06-15, vendored

Serde-inspired serialization library replacing kiota's SerializationWriter/ParseNode pattern.
Vendored at `lib/serde/`, referenced in `shard.yml`.

| Format | Serialize | Deserialize | Auto-derive | Annotations |
|---|---|---|---|---|
| JSON | `JsonSerializer` | `JsonDeserializer` | `from_json`, `to_json` | `@[Field(key:, ignore:)]` |
| XML | `XmlSerializer` | `XmlDeserializer` | `from_xml` | ✓ |
| YAML | `YamlSerializer` | `YamlDeserializer` | `from_yaml`, `to_yaml` | ✓ |
| Text | `TextSerializer` | `TextDeserializer` | — | — |
| Form | `FormSerializer` | `FormDeserializer` | — | — |
| Multipart | `MultipartSerializer` | `MultipartDeserializer` | — | — |

- [x] All 6 format serializers + deserializers
- [x] `Serde::Auto` macro (serialize, deserialize, from_json/xml/yaml, to_json/yaml)
- [x] `Serde::Registry` (content-type → serializer/deserializer factory)
- [x] `@[Serde::Field]` annotation (key alias, ignore)
- [x] IO streaming + zero-alloc nested objects
- [x] Pull-parser fast paths: JSON::PullParser, XML::Reader, YAML::PullParser
- [x] Stdlib-compatible: to_json(JSON::Builder), to_yaml(YAML::Nodes::Builder)

### Adapter Integration — done

- [x] StdlibRequestAdapter accepts serde_registry + serializer_for/deserializer_for
- [x] parse_response uses serde dispatch (content-type negotiation)
- [x] Built-in type extensions (String, Int32, Bool, etc. implement deserialize)

### Code Generator — done

- [x] `ClassWriter` emits `include Serde::Auto` instead of `include JSON::Serializable`
- [x] `CodeRenderer` preamble adds `require "serde"`
- [x] Request builder body serialization: `body.to_json.to_slice` delegates to `Serde::Auto#to_json`
- [x] Error model deserialization: works via `from_json` from `Serde::Auto`
- [ ] Discriminator support in `Serde::Auto` (replacing `use_json_discriminator`)

### CLI

- [x] `--backing-store` flag wired to CrystalRefiner
- [x] `--serializer` / `--deserializer` — not needed; serde Registry handles at runtime via adapter

---

## 1. CodeDOM Foundation — completed

Abstract base classes forming the CodeDOM type hierarchy.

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

- [x] `OpenApiUrlTreeNodeExtensions` — namespace from path
- [x] `OpenApiSchemaExtensions` — schema_name, array?, object?, enum?, type_for_schema
- [x] `OpenApiDocumentExtensions` — api_root_url
- [x] `OpenApiOperationExtensions` — response_schema, request_schema
- [x] `OpenApiSettingsExtensions` — intentional divergence (Crystal uses JSON::Serializable)

## 9. Core Pipeline — completed

- [x] `KiotaBuilder` — CreateUriSpace, CreateSourceModel, CreateRequestBuilderClass, operation methods
- [x] `OpenApiDocumentDownloadService` — load_from_file

## 10. Path Segmenters — completed

- [x] `IPathSegmenter`, `CommonPathSegmenter`

## 11. OpenAPI Native Model — completed

Crystal-native replacements for `Microsoft.OpenApi` NuGet.

- [x] `OpenApiDocument`, `OpenApiSchema`, `OpenApiPathItem`, `OpenApiOperation`, `OpenApiParameter`
- [x] `OpenApiResponse`, `OpenApiRequestBody`, `OpenApiMediaType`, `OpenApiServer`, `OpenApiTag`
- [x] `OpenApiReference`, `OpenApiComponents`, `OpenApiUrlTreeNode`
- [x] `OpenApiInfo`, `OpenApiDiscriminator`, `OpenApiExternalDocs`
- [x] JSON deserialization, YAML deserialization (stdlib)

---

## 12. Code Generator (Crystal) — completed

Template-based Crystal code generator producing Kiota-style fluent request builder API.

- [x] `LanguageWriter` — indentation, block management
- [x] `CrystalConventions` — type mapping
- [x] `PropertyWriter` — property declarations with nullable/required
- [x] `MethodWriter` — executor/generator methods with request_configuration
- [x] `ConstructorWriter` — ivar capture constructors
- [x] `ClassWriter` — class composition with sub-writers
- [x] `CodeRenderer` — namespace traversal, file output, cross-file requires
- [x] ECR templates (inlined in writers)
- [x] Runtime abstractions: `RequestAdapter`, `RequestInfo`, `AuthenticationProvider`, `SerializationWriter`, `ParseNode`, `Parsable`, `AdditionalDataHolder`, `BackingStore`
- [x] `StdlibRequestAdapter` — `HTTP::Client` + `spawn` + `Channel(T)`
- [x] Snake_case file naming, PascalCase class naming
- [x] CLI with `erdnaxeli/clip` — `generate` command

---

## 13. CLI — completed

- [x] `generate` command: `-d/--openapi`, `-o/--output`, `-c/--client-name`, `--models-name`, `--co/--clean-output`
- [x] `--help` auto-generated by clip

---

## 14. BackingStore — partial

Model property dirty-tracking for PATCH semantics. Separate from OAuth2 token caching.

### Runtime abstractions (completed)

- [x] `BackingStore` module — `get`, `set`, `enumerate_keys`, `subscribe`, `changed_values`, `return_only_changed_values?`, `initialization_completed?` (`src/openapi/http/backing_store.cr:6-20`)
- [x] `BackedModel` module — `abstract def backing_store : BackingStore` (`src/openapi/http/backing_store.cr:22-24`)
- [x] `BackingStoreFactory` singleton — `Proc(BackingStore)` defaulting `InMemoryBackingStore` (`src/openapi/http/backing_store.cr:28-30`)
- [x] `InMemoryBackingStore` — hash store + `@changed : Set(String)` + subscribers (`src/openapi/http/backing_store.cr:32-160`)

### Code generation (done)

Upstream ref: `KiotaBuilder.cs:2531-2558` (`AddSerializationMembers` with `usesBackingStore` param).
Upstream ref: `CommonLanguageRefiner.cs:90` (adds `IBackedModel` to implements).

- [x] Code generation: add `include BackedModel` to model classes when `uses_backing_store` is enabled
- [x] Code generation: add `@backing_store : BackingStore` property to model classes (default: `BackingStoreFactory.instance.call`)
- [x] Code generation: model property getters delegate to backing store when `initialization_completed?` is true + `return_only_changed?`
- [x] Code generation: model property setters notify backing store to mark changed keys
- [x] `CrystalRefiner`: add `BackedModel` to model class implements (upstream ref: `CommonLanguageRefiner.cs:90`)
- [x] Code generation: `from_json` method for backed models — explicit property setter calls with type coercion
- [x] `StdlibRequestAdapter.enable_backing_store` — stores `BackingStoreFactoryProc`

### Verification checklist

- [x] BackingStore runtime spec: `InMemoryBackingStore` tracks changed keys
- [x] BackingStore runtime spec: `return_only_changed_values` excludes unchanged keys
- [x] BackingStore runtime spec: subscribers fire on property changes
- [x] BackingStore runtime spec: `initialization_completed` gates dirty tracking
- [x] Generated model spec: model class includes `BackedModel` when backing store enabled
- [x] Generated model spec: model property get/set routes through backing store
- [x] Integration spec: `CrystalRefiner` → `ClassWriter` produces BackedModel output
- [x] Generated model spec: `from_json` deserializes through property setters into backing store
- [x] Integration spec: `enable_backing_store` on adapter flows through to model deserialization

---

## 15. Auth & Token Store — completed

- [x] `AuthenticationProvider` module (`src/openapi/http/authentication_provider.cr`)
- [x] `AccessTokenProvider` module (`src/openapi/http/auth_provider.cr:60-63`)
- [x] `AnonymousAuthenticationProvider`
- [x] `ApiKeyAuthenticationProvider` (Header + QueryParameter)
- [x] `BaseBearerTokenAuthenticationProvider` (Authorization: Bearer header)
- [x] `BearerTokenAccessTokenProvider` (static PAT)
- [x] `OAuth2AccessTokenProvider` — state-machine (Unauthenticated/Authenticated/Expired/Error) with client_credentials, device_code, refresh_token flows (`src/openapi/http/oauth2_provider.cr:93`)
- [x] `TokenStore` — JSON file persistence (`src/openapi/http/oauth2_provider.cr:52`)
- [x] `CachingAccessTokenProvider` — wraps concrete provider with 6-month file cache (`src/openapi/http/caching_access_token_provider.cr:22`)
- [x] `XdgTokenStore` — `$XDG_CONFIG_HOME/openapi_cr/{app_id}-{host}.json` path (`src/openapi/http/caching_access_token_provider.cr:96`)
- [x] `AllowedHostsValidator` (`src/openapi/http/allowed_hosts_validator.cr`)
- [x] Generated client convenience: `with_pat(token)`, `anonymous`, `create_token_store(app_id)`, `API_ROOT`, `HOST` constants
- [x] Generated client: no-arg constructor auto-creates `StdlibRequestAdapter`

---

## 16. Serialization Formats — partial

kiota supports multiple serialization formats through `ISerializationWriter`/`IParseNode` abstractions.
Upstream ref: `GenerationConfiguration.cs` structured MIME types.
Our Crystal port uses `JSON::Serializable` directly (Crystal idiom, per AGENTS.md).

### JSON (`application/json`) — completed

kiota uses `ISerializationWriter`/`IParseNode` interfaces; we use Crystal's `JSON::Serializable`.

- [x] Model serialization: `to_json(JSON::Builder)` for backed models, `JSON::Serializable` for non-backed
- [x] Model deserialization: `from_json(string)` for backed models, `JSON::Serializable` for non-backed
- [x] Request body serialization: `body.to_json.to_slice` in generated code
- [x] Response body deserialization: `T.from_json(response.body)` in adapter
- [x] Error body deserialization: `error_class.from_json(response.body)` via error mappings
- [x] Content-Type: `application/json` header in generated request builders

### Serialization Abstractions — partial

kiota uses `ISerializationWriter` and `IParseNode` as the universal serialization interface.
We use Crystal's `JSON::Serializable` and `JSON::Builder` directly (intentional divergence).

- [x] `SerializationWriter` module — abstract interface (`src/openapi/http/serialization_writer.cr`)
- [x] `ParseNode` module — abstract interface (`src/openapi/http/parse_node.cr`)
- [ ] `SerializationWriter` implementations per format (Json, Text, Form, Multipart)
- [ ] `ParseNode` implementations per format
- [x] `SerializationWriterFactory` registry pattern (`SerializationWriterFactoryRegistry`)
- [x] `ParseNodeFactory` registry pattern (`ParseNodeFactoryRegistry`)
- [ ] Content-type negotiation dispatch in adapter (currently hardcoded to `application/json`; registry wiring complete)

### Text (`text/plain`) — missing

- [ ] Text serialization writer
- [ ] Text parse node
- [ ] Generated code emits `text/plain` Content-Type for text operations
- [ ] Adapter handles `text/plain` responses

### Form (`application/x-www-form-urlencoded`) — missing

- [ ] Form serialization writer
- [ ] Form parse node
- [ ] Generated code emits `application/x-www-form-urlencoded` for form operations
- [ ] Adapter handles form-encoded responses

### Multipart (`multipart/form-data`) — missing

- [ ] Multipart serialization writer
- [ ] Multipart parse node
- [ ] `MultipartBody` in runtime abstractions (`src/openapi/http/multipart_body.cr`)
- [ ] Generated code emits `multipart/form-data` for file upload operations

### XML (`application/xml`, `text/xml`) — missing

- [ ] XML serialization writer (kiota has partial XML support via lock file)
- [ ] XML parse node
- [ ] Crystal XML serialization shard integration

---

## 17. API Client Configuration — missing

kiota's `GenerationConfiguration` provides user-facing configuration. We use CLI flags.

- [x] `--include-path` / `--exclude-path` — path filtering
- [x] `--client-name` / `--models-name` — namespace naming
- [x] `--clean-output` — output cleanup
- [ ] `--backing-store` flag — enable/disable backing store (currently `CrystalRefiner.uses_backing_store?`)
- [ ] `--serializer` / `--deserializer` flags — pluggable serialization
- [ ] `config.structured_mime_types` — content-type negotiation

---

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
| 13. CLI | completed |
| 14. BackingStore | done |
| 15. Auth & Token Store | completed |
| 16. Serialization Formats | **partial** (JSON done, Text/Form/Multipart/XML missing) |
| 17. API Client Configuration | **partial** (CLI done, backing-store flag + serializer config missing) |

**46/46 source items ported (1 intentional divergence). 536 specs passing.**

Last updated: 2026-06-15
