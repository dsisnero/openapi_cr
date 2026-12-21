# Detailed Parity Checklist

Status: archived historical checklist (snapshot 2026-08-05). Live state is in
[`plans/parity.md`](parity.md); active open items are in
[`plans/parity/open-work.md`](parity/open-work.md).

Upstream: microsoft/kiota (v1.32.2)
Target: Crystal openapi_cr
Master roadmap: [`plans/parity.md`](parity.md)

This is the detailed completion ledger for the master roadmap. It records
implemented features; open work is sequenced in `parity.md`.

716 specs, 0 failures as of 2026-08-05

---

## 1. CodeDOM AST

| # | Feature | Status |
|---|---|---|
| 1 | CodeElement, CodeTerminal, CodeBlock | [x] |
| 2 | CodeNamespace, find/add namespace | [x] |
| 3 | CodeClass, CodeClassKind (Model, RequestBuilder) | [x] — includes wire-name indexing, collision disambiguation, and inherited property identity |
| 4 | CodeMethod, CodeMethodKind (RequestExecutor, RequestGenerator, RawUrlBuilder, etc.) | [x] — return-type ownership; parameter collection; error mapping; accepted-response metadata; and accessor/overload behavior |
| 5 | CodeProperty, CodePropertyKind (Custom, UrlTemplate, RequestAdapter, PathParameters, BackingStore) | [x] — type ownership and clone isolation |
| 6 | CodeParameter, CodeParameterKind | [x] |
| 7 | CodeEnum, CodeEnumOption | [x] |
| 8 | CodeIndexer | [x] |
| 9 | CodeType, CodeTypeBase, CodeComposedTypeBase, CodeUnionType, CodeIntersectionType | [x] — includes clone isolation for generic-parameter collections |
| 10 | CodeTypeCollectionKind (None, Array, Complex) | [x] |
| 11 | CodeDocumentation, DiscriminatorInformation, DeprecationInformation | [x] — documentation token matching, composed fallback, and clone isolation |
| 12 | CodeNamespace#update_references_to_renamed_classes | [x] |

## 2. OpenAPI Parser & URL Tree

| # | Feature | Status |
|---|---|---|
| 13 | OpenApiDocument from JSON/YAML | [x] |
| 14 | OpenApiSchema, OpenApiPathItem, OpenApiOperation, OpenApiParameter | [x] |
| 15 | OpenApiUrlTreeNode (path tree) | [x] |
| 16 | OpenApiSchemaExtensions (class_name, array?, enum?, semantically_meaningful?) | [x] |
| 17 | OpenApiUrlTreeNodeExtensions (namespace_from_path, cleanup_parameters_from_path) | [x] |
| 18 | get_class_name / get_navigation_property_name / get_segment_name (schema-first priority) | [x] |
| 19 | Response $ref resolution through document components | [x] |
| 20 | OpenApiOperationExtensions (response_schema) | [x] |
| 21 | IsODataPrimitiveType detection | [x] |
| 22 | IsInclusiveUnion / IsExclusiveUnion | [x] |
| 23 | Path segment sanitization ($, @, -, (), function notation) | [x] |

## 3. Core Pipeline (KiotaBuilder)

| # | Feature | Status |
|---|---|---|
| 24 | CreateUriSpace (URL tree) | [x] |
| 25 | CreateSourceModel (CodeDOM) | [x] |
| 26 | CreateModelClass (allOf merge, inheritance) | [x] |
| 27 | CreateRequestBuilderClass (schema-first naming via node_schema_name) | [x] |
| 28 | CreateOperationMethods (executor + request info) | [x] |
| 29 | CreateQueryParameterClass | [x] |
| 30 | Filter paths (include/exclude patterns) | [x] |
| 31 | Unwrap OData collection wrapper ({value: [...]}) | [x] |
| 32 | Discriminator property + mapping | [x] |
| 33 | Error mappings (add_error_mappings) | [x] CodeDOM only |
| 34 | Response schema resolution (2XX/201/200 wildcard codes + $ref) | [x] |

## 4. Code Writers (Crystal output)

| # | Feature | Status |
|---|---|---|
| 35 | LanguageWriter (indent, start_block, close_block) | [x] |
| 36 | ClassWriter (class declaration, superclass, includes) | [x] |
| 37 | PropertyWriter (property/getter/Custom/RequestBuilder) | [x] |
| 38 | MethodWriter (executor, request_info, raw_url_builder) | [x] |
| 39 | ConstructorWriter (DI constructor, with_pat, from_env, with_client_credentials) | [x] |
| 40 | CodeRenderer (namespace tree -> files, auto-require resolution) | [x] |
| 41 | CrystalPathSegmenter (port of RubyPathSegmenter, snake_case) | [x] |
| 42 | CrystalConventions (type mappings) | [x] |
| 43 | Doc comment emission (# description from OpenAPI) | [x] |
| 44 | `use_discriminator` macro emission | [x] |
| 45 | CrystalRefiner (reserved names, class disambiguation, property disambiguation) | [x] |
| 46 | CrystalRefiner update_references_to_escaped_classes | [x] |
| 47 | BackingStore codegen (backed model, field deserializers) | [x] |

## 5. Serde Library

| # | Feature | Status |
|---|---|---|
| 48 | Serializer/Deserializer interfaces | [x] |
| 49 | JsonSerializer / JsonDeserializer | [x] |
| 50 | XmlSerializer / XmlDeserializer | [x] |
| 51 | YamlSerializer / YamlDeserializer | [x] |
| 52 | TextSerializer / TextDeserializer | [x] |
| 53 | FormSerializer / FormDeserializer | [x] |
| 54 | MultipartSerializer / MultipartDeserializer | [x] |
| 55 | Serde::Auto macro (serialize, deserialize, from_json/xml/yaml, to_json/yaml) | [x] |
| 56 | @[Serde::Field] annotation (key, ignore) | [x] |
| 57 | Serde::Unmapped (capture unknown fields) | [x] |
| 58 | use_discriminator macro | [x] |
| 59 | Serde::Registry (content-type -> factory) | [x] |
| 60 | Nilable types in from_json | [x] |
| 61 | Nilable types in deserialize | [x] |
| 62 | allocate+setters pattern for self.deserialize | [x] |

## 6. HTTP Runtime (Adapter)

| # | Feature | Status |
|---|---|---|
| 63 | RequestAdapter module | [x] |
| 64 | StdlibRequestAdapter (HTTP::Client + spawn + Channel(T)) | [x] |
| 65 | RequestInfo struct | [x] |
| 66 | Serde extensions | [x] |
| 67 | SerializationWriter / ParseNode interfaces | [x] |
| 68 | Parsable / AdditionalDataHolder modules | [x] |
| 69 | OpenApi::RequestAliases module | [x] |

## 7. Authentication

| # | Feature | Status |
|---|---|---|
| 70 | AuthenticationProvider module | [x] |
| 71 | AnonymousAuthenticationProvider | [x] |
| 72 | ApiKeyAuthenticationProvider | [x] |
| 73 | BaseBearerTokenAuthenticationProvider | [x] |
| 74 | BearerTokenAccessTokenProvider | [x] |
| 75 | EnvAccessTokenProvider | [x] |
| 76 | AllowedHostsValidator | [x] |
| 77 | OAuth2AccessTokenProvider | [x] |
| 78 | CachingAccessTokenProvider | [x] |
| 79 | TokenStore | [x] |
| 80 | XdgTokenStore | [x] |
| 81 | Claims challenge (CAE) support | [x] |
| 82 | Authorization Code flow | [x] |

## 8. CLI

| # | Feature | Status |
|---|---|---|
| 83 | generate command | [x] |
| 84 | show command | [x] |
| 85 | search command | [x] |
| 86 | download command | [x] |
| 87 | info command | [x] |
| 88 | login command | [x] |
| 89 | logout command | [x] |
| 90 | update command | [x] |

## 9. Generated Client Runtime Features

| # | Feature | Status |
|---|---|---|
| 91 | Fluent API | [x] |
| 92 | Channel(T) return types | [x] |
| 93 | RequestConfiguration + query parameter classes | [x] |
| 94 | BaseRequestBuilder with path_parameters + request_adapter | [x] |
| 95 | Indexer (def [](id : String)) | [x] |
| 96 | API_ROOT + HOST constants | [x] |
| 97 | Factory methods | [x] |
| 98 | Schema-first naming (GetClassName / GetNavigationPropertyName) | [x] |
| 99 | Paging | [x] |
| 100 | Error mappings | [x] |
| 101 | Middleware (retry, redirect, injectable telemetry) | [x] |
| 102 | **Streaming** | [x] |
| 103 | Multipart | [x] |
| 107 | Bounded OpenAPI corpus generation and compilation (Graph, GitHub, Petstore) | [x] |
| 104 | **Enum model generation** | [x] |
| 105 | Union/intersection types | [x] (oneOf uses wrappers; object anyOf intersections render as flattened models) |
| 106 | Untyped JSON | [x] |

## 10. BackingStore

| # | Feature | Status |
|---|---|---|
| 107 | InMemoryBackingStore | [x] |
| 108 | BackingStoreFactory | [x] |
| 109 | BackedModel module | [x] |
| 110 | Backing store codegen flag | [x] |

---

## Summary

| Category | Items | Done | Remaining |
|---|---|---|---|
| 1. CodeDOM AST | 12 | 12 | 0 |
| 2. OpenAPI Parser & URL Tree | 11 | 11 | 0 |
| 3. Core Pipeline | 11 | 11 | 0 |
| 4. Code Writers | 13 | 13 | 0 |
| 5. Serde Library | 15 | 15 | 0 |
| 6. HTTP Runtime | 7 | 7 | 0 |
| 7. Authentication | 13 | 13 | 0 |
| 8. CLI | 8 | 8 | 0 |
| 9. Generated Client Features | 16 | 16 | 0 |
| 10. BackingStore | 4 | 4 | 0 |
| **Total** | **110** | **110** | **0** |

## Follow-up inventory work

- Reconcile the strict API-level C# Builder inventory in bounded feature slices.

Last updated: 2026-08-06
