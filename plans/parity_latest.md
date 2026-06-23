# Parity Latest — Feature-Level Checklist

Upstream: microsoft/kiota (v1.32.2)
Target: Crystal openapi_cr
636 specs, 0 failures as of baseline

---

## 1. CodeDOM AST

| # | Feature | Status |
|---|---|---|
| 1 | CodeElement, CodeTerminal, CodeBlock | [x] |
| 2 | CodeNamespace, find/add namespace | [x] |
| 3 | CodeClass, CodeClassKind (Model, RequestBuilder) | [x] |
| 4 | CodeMethod, CodeMethodKind (RequestExecutor, RequestGenerator, RawUrlBuilder, etc.) | [x] |
| 5 | CodeProperty, CodePropertyKind (Custom, UrlTemplate, RequestAdapter, PathParameters, BackingStore) | [x] |
| 6 | CodeParameter, CodeParameterKind | [x] |
| 7 | CodeEnum, CodeEnumOption | [x] |
| 8 | CodeIndexer | [x] |
| 9 | CodeType, CodeTypeBase, CodeComposedTypeBase, CodeUnionType, CodeIntersectionType | [x] |
| 10 | CodeTypeCollectionKind (None, Array, Complex) | [x] |
| 11 | CodeDocumentation, DiscriminatorInformation, DeprecationInformation | [x] |

## 2. OpenAPI Parser & URL Tree

| # | Feature | Status |
|---|---|---|
| 12 | OpenApiDocument from JSON/YAML | [x] |
| 13 | OpenApiSchema, OpenApiPathItem, OpenApiOperation, OpenApiParameter | [x] |
| 14 | OpenApiUrlTreeNode (path tree) | [x] |
| 15 | OpenApiSchemaExtensions (class_name, array?, enum?, semantically_meaningful?) | [x] |
| 16 | OpenApiUrlTreeNodeExtensions (namespace_from_path, cleanup_parameters_from_path) | [x] |
| 17 | OpenApiOperationExtensions (response_schema) | [x] |
| 18 | IsODataPrimitiveType detection | [x] |
| 19 | IsInclusiveUnion / IsExclusiveUnion | [x] |
| 20 | Path segment sanitization ($, @, -, (), function notation) | [x] |

## 3. Core Pipeline (KiotaBuilder)

| # | Feature | Status |
|---|---|---|
| 21 | CreateUriSpace (URL tree) | [x] |
| 22 | CreateSourceModel (CodeDOM) | [x] |
| 23 | CreateModelClass (allOf merge, inheritance) | [x] |
| 24 | CreateRequestBuilderClass | [x] |
| 25 | CreateOperationMethods (executor + request info) | [x] |
| 26 | CreateQueryParameterClass | [x] |
| 27 | Filter paths (include/exclude patterns) | [x] |
| 28 | Unwrap OData collection wrapper ({value: [...]}) | [x] |
| 29 | Discriminator property + mapping | [x] |
| 30 | Error mappings (add_error_mappings) | [x] CodeDOM only |

## 4. Code Writers (Crystal output)

| # | Feature | Status |
|---|---|---|
| 31 | LanguageWriter (indent, start_block, close_block) | [x] |
| 32 | ClassWriter (class declaration, superclass, includes) | [x] |
| 33 | PropertyWriter (property/getter/Custom/RequestBuilder) | [x] |
| 34 | MethodWriter (executor, request_info, raw_url_builder) | [x] |
| 35 | ConstructorWriter (DI constructor, with_pat, from_env, with_client_credentials) | [x] |
| 36 | CodeRenderer (namespace tree → files, auto-require resolution) | [x] |
| 37 | CrystalConventions (type mappings) | [x] |
| 38 | Doc comment emission (# description from OpenAPI) | [x] |
| 39 | `use_discriminator` macro emission | [x] |
| 40 | CrystalRefiner (reserved names, class disambiguation, property disambiguation) | [x] |
| 41 | BackingStore codegen (backed model, field deserializers) | [x] |

## 5. Serde Library

| # | Feature | Status |
|---|---|---|
| 42 | Serializer/Deserializer interfaces | [x] |
| 43 | JsonSerializer / JsonDeserializer | [x] |
| 44 | XmlSerializer / XmlDeserializer | [x] |
| 45 | YamlSerializer / YamlDeserializer | [x] |
| 46 | TextSerializer / TextDeserializer | [x] |
| 47 | FormSerializer / FormDeserializer | [x] |
| 48 | MultipartSerializer / MultipartDeserializer | [x] |
| 49 | Serde::Auto macro (serialize, deserialize, from_json/xml/yaml, to_json/yaml) | [x] |
| 50 | @[Serde::Field] annotation (key, ignore) | [x] |
| 51 | Serde::Unmapped (capture unknown fields) | [x] |
| 52 | use_discriminator macro | [x] |
| 53 | Serde::Registry (content-type → factory) | [x] |
| 54 | Nilable types in from_json (Bool?, Int32?, Float64?, Array? , Serde::Serialize?) | [x] |
| 55 | Nilable types in deserialize (Deserializer path) | [x] |
| 56 | allocate+setters pattern for self.deserialize | [x] |

## 6. HTTP Runtime (Adapter)

| # | Feature | Status |
|---|---|---|
| 57 | RequestAdapter module (send, send_collection, send_no_content, send_primitive, send_stream) | [x] |
| 58 | StdlibRequestAdapter (HTTP::Client + spawn + Channel(T)) | [x] |
| 59 | RequestInfo struct | [x] |
| 60 | Serde extensions (String.deserialize, Int32.deserialize, etc.) | [x] |
| 61 | SerializationWriter / ParseNode interfaces | [x] |
| 62 | Parsable / AdditionalDataHolder modules | [x] |
| 63 | OpenApi::RequestAliases module | [x] |

## 7. Authentication

| # | Feature | Status |
|---|---|---|
| 64 | AuthenticationProvider module | [x] |
| 65 | AnonymousAuthenticationProvider | [x] |
| 66 | ApiKeyAuthenticationProvider (query/header + AllowedHostsValidator) | [x] |
| 67 | BaseBearerTokenAuthenticationProvider | [x] |
| 68 | BearerTokenAccessTokenProvider (static PAT) | [x] |
| 69 | EnvAccessTokenProvider (MS_GRAPH_TOKEN) | [x] |
| 70 | AllowedHostsValidator | [x] |
| 71 | OAuth2AccessTokenProvider (client_credentials, device_code, refresh) | [x] |
| 72 | CachingAccessTokenProvider (XDG file cache, 6-month TTL) | [x] |
| 73 | TokenStore (JSON file read/write) | [x] |
| 74 | XdgTokenStore (XDG_CONFIG_HOME paths) | [x] |
| 75 | Claims challenge (CAE) support | [x] |
| 76 | Authorization Code flow (OAuth2 callback server) | [ ] |

## 8. CLI

| # | Feature | Status |
|---|---|---|
| 77 | generate command | [x] |
| 78 | show command (tree display + --max-depth) | [x] |
| 79 | search command (ApisGuru, 24h cache) | [x] |
| 80 | download command (URL or ApisGuru key) | [x] |
| 81 | info command (--json) | [x] |
| 82 | login command (github --pat TOKEN) | [x] |
| 83 | logout command (github) | [x] |
| 84 | update command (lock files) | [ ] |

## 9. Generated Client Runtime Features

| # | Feature | Status |
|---|---|---|
| 85 | Fluent API (client.me.drive.root.children.get) | [x] |
| 86 | Channel(T) return types | [x] |
| 87 | RequestConfiguration + query parameter classes | [x] |
| 88 | BaseRequestBuilder with path_parameters + request_adapter | [x] |
| 89 | Indexer (def [](id : String)) | [x] |
| 90 | API_ROOT + HOST constants | [x] |
| 91 | Factory methods (with_pat, from_env, anonymous, with_client_credentials, create_token_store) | [x] |
| 92 | **Paging** — @odata.nextLink loop in generated executor methods | [ ] |
| 93 | **Error mappings** — emitted in generated get()/post() calls | [ ] |
| 94 | **Middleware** — RetryHandler, RedirectHandler, TelemetryHandler | [ ] |
| 95 | **Streaming** — send_stream in generated methods | [x] |
| 96 | **Multipart** — multipart request body generation | [ ] |
| 97 | **Enum model generation** — `enum Foo; A; B; end` from OpenAPI enums | [x] |
| 98 | **Union/intersection types** — CodeUnionType/CodeIntersectionType emitted in Crystal | [ ] |
| 99 | **Untyped JSON** — JSON::Any property support in models | [ ] |

## 10. BackingStore

| # | Feature | Status |
|---|---|---|
| 100 | InMemoryBackingStore | [x] |
| 101 | BackingStoreFactory | [x] |
| 102 | BackedModel module | [x] |
| 103 | Backing store codegen flag (--backing-store) | [x] |

---

## Summary

| Category | Items | Done | Remaining |
|---|---|---|---|
| 1. CodeDOM AST | 11 | 11 | 0 |
| 2. OpenAPI Parser & URL Tree | 9 | 9 | 0 |
| 3. Core Pipeline | 10 | 10 | 0 |
| 4. Code Writers | 11 | 11 | 0 |
| 5. Serde Library | 15 | 15 | 0 |
| 6. HTTP Runtime | 7 | 7 | 0 |
| 7. Authentication | 13 | 12 | 1 |
| 8. CLI | 8 | 7 | 1 |
| 9. Generated Client Features | 15 | 9 | 6 |
| 10. BackingStore | 4 | 4 | 0 |
| **Total** | **103** | **98** | **4** |

## Remaining (8 items)

| # | Feature | Priority | Notes |
|---|---|---|---|
| 76 | Authorization Code flow | P2 | OAuth2 callback server |
| 84 | CLI update command | P2 | Lock file format |
| 92 | Paging (nextLink) | P0 | emit while loop in executors |
| 93 | Error mappings (generated) | P0 | emit error_mappings hash in get() |
| 94 | Middleware (retry/redirect/telemetry) | P1 | HTTP handler chain |
| 95 | Streaming (send_stream) | P1 | binary response support |
| 96 | Multipart request generation | P1 | form-data body builder |
| 97 | Enum model generation | P1 | enum Foo; A; B end |
| 98 | Union/intersection type emission | P1 | CodeUnionType in Crystal |

Last updated: 2026-06-22
