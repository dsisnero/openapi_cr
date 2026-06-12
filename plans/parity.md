# Parity Plan

Upstream: `vendor/kiota` (tag v1.32.2) — C# Kiota Builder
Target: Crystal (`src/openapi_cr/`)
Generated manifests: `plans/inventory/csharp_source_parity.tsv`, `plans/inventory/csharp_test_parity.tsv`
Working ledger: `plans/inventory/csharp_port_inventory.tsv`

---

## 1. CodeDOM Foundation

Abstract base classes forming the CodeDOM type hierarchy.

- [x] `CodeElement` — abstract base for all CodeDOM elements, parent/child protocol
- [x] `CodeTerminal` — leaf node base (no children except via base)
- [x] `CodeTerminalWithKind` — terminal with enum kind discriminator
- [x] `CodeBlock` — element with start/end blocks and InnerChildElements (includes BlockDeclaration, BlockEnd)
- [x] `ProprietableBlock` — block that can own properties and methods (includes ProprietableBlockDeclaration)
- [x] `CodeProperty` — minimal stub (CodePropertyKind enum, type, serialization name)
- [x] `CodeMethod` — minimal stub (CodeMethodKind enum, return_type, async/static/abstract)
- [x] `CodeClass` — minimal stub extending ProprietableBlock
- [x] `CodeDocumentation` — stub (DescriptionTemplate, TypeReferences)
- [x] `CodeTypeBase` — stub base for type references
- [x] `IDocumentedElement` / `IProprietableBlock` — interface modules

**Mapped:**
- `CodeDOM/CodeElement.cs::class::CodeElement`
- `CodeDOM/CodeTerminal.cs::class::CodeTerminal`
- `CodeDOM/CodeTerminalWithKind.cs::class::CodeTerminalWithKind`
- `CodeDOM/CodeBlock.cs::class::CodeBlock`
- `CodeDOM/ProprietableBlock.cs::class::ProprietableBlock`

---

## 2. CodeDOM Enums

Enum discriminators used throughout the CodeDOM (nested in C#; extracted in Crystal).

- [x] `AccessModifier` — Public, Protected, Private
- [ ] `CodeClassKind` — Custom, QueryParameters, QueryParametersMap, etc.
- [ ] `CodeMethodKind` — Custom, IndexerBackwardCompatibility, RequestExecutor, etc.
- [ ] `CodePropertyKind` — Custom, RequestBuilder, QueryParameter, etc.
- [ ] `CodeTypeKind` — Custom, Primitive, Array, Object, Enum, Union, Intersection
- [ ] `CodeParameterKind` — Custom, QueryParameter, RequestBody, etc.
- [ ] `CodeInterfaceKind` — Custom, IParsable, IAdditionalDataHolder, etc.
- [ ] `CodeFunctionKind` / `CodeConstantKind` / `CodeEnumKind` — as needed

**Mapped:**
- `CodeDOM/AccessModifier.cs::enum::AccessModifier`

---

## 3. CodeDOM Interfaces / Mixins

C# interfaces mapped to Crystal modules with abstract methods.

- [x] `ICodeElement` — element identity and hierarchy
- [x] `IBlock` — block structure (start/end block delimiters, find, usings)
- [ ] `IDocumentedElement` — documentation comments
- [ ] `IDeprecableElement` — deprecation metadata
- [ ] `IAccessibleElement` — access modifiers
- [ ] `IAlternativeName` — alternative serialization names
- [ ] `ITypeDefinition` — type definition protocol
- [ ] `IDiscriminatorInformationHolder` — polymorphic discriminator

**Mapped:**
- `CodeDOM/ICodeElement.cs::interface::ICodeElement`
- `CodeDOM/IBlock.cs::interface::IBlock`
- `CodeDOM/IDocumentedElement.cs::interface::IDocumentedElement`
- `CodeDOM/IDeprecableElement.cs::interface::IDeprecableElement`
- `CodeDOM/IAccessibleElement.cs::interface::IAccessibleElement`
- `CodeDOM/IAlternativeName.cs::interface::IAlternativeName`
- `CodeDOM/ITypeDefinition.cs::interface::ITypeDefinition`
- `CodeDOM/IDiscriminatorInformationHolder.cs::interface::IDiscriminatorInformationHolder`

---

## 4. CodeDOM Core Types

The primary CodeDOM node types used in tree construction.

- [x] `CodeNamespace` — top-level namespace container (InitRootNamespace, AddClass, AddEnum, FindNamespaceByName, AddNamespace, Depth)
- [x] `CodeClass` — minimal stub extending ProprietableBlock
- [x] `CodeEnum` — enum definition (Options, Flags, AddOption)
- [x] `CodeEnumOption` — enum member option
- [x] `CodeMethod` — method definition (Parameters, ReturnType, async?/static?/abstract?)
- [x] `CodeProperty` — property definition (CodePropertyKind, Type, wire_name)
- [x] `CodeParameter` — parameter definition (CodeParameterKind, Type, optional?, wire_name)

**Mapped:**
- `CodeDOM/CodeNamespace.cs::class::CodeNamespace`
- `CodeDOM/CodeFile.cs::class::CodeFile`
- `CodeDOM/CodeClass.cs::class::CodeClass`
- `CodeDOM/CodeEnum.cs::class::CodeEnum`
- `CodeDOM/CodeEnumOption.cs::class::CodeEnumOption`
- `CodeDOM/CodeMethod.cs::class::CodeMethod`
- `CodeDOM/CodeProperty.cs::class::CodeProperty`
- `CodeDOM/CodeParameter.cs::class::CodeParameter`

---

## 5. CodeDOM Advanced Types

Additional CodeDOM node types for interface, function, constant, and indexer.

- [ ] `CodeInterface` — interface definition
- [ ] `CodeFunction` — function definition
- [ ] `CodeConstant` — constant definition
- [ ] `CodeIndexer` — indexer definition

**Mapped:**
- `CodeDOM/CodeInterface.cs::class::CodeInterface`
- `CodeDOM/CodeFunction.cs::class::CodeFunction`
- `CodeDOM/CodeConstant.cs::class::CodeConstant`
- `CodeDOM/CodeIndexer.cs::class::CodeIndexer`

---

## 6. CodeDOM Type System

Type references, composed types (union/intersection), and collection kinds.

- [ ] `CodeTypeBase` — abstract base for type references
- [ ] `CodeComposedTypeBase` — abstract base for union/intersection types
- [ ] `CodeType` — type reference with TypeDefinition and CollectionKind
- [ ] `CodeUnionType` — union type (oneOf)
- [ ] `CodeIntersectionType` — intersection type (allOf)

**Mapped:**
- `CodeDOM/CodeTypeBase.cs::class::CodeTypeBase`
- `CodeDOM/CodeComposedTypeBase.cs::class::CodeComposedTypeBase`
- `CodeDOM/CodeType.cs::class::CodeType`
- `CodeDOM/CodeUnionType.cs::class::CodeUnionType`
- `CodeDOM/CodeIntersectionType.cs::class::CodeIntersectionType`

---

## 7. CodeDOM Utilities

Supporting types: imports, documentation, discriminators, deprecation, tracker.

- [ ] `CodeUsing` — import/using statement
- [ ] `CodeDocumentation` — doc comments
- [ ] `DiscriminatorInformation` — polymorphic discriminator info
- [ ] `DeprecationInformation` — deprecation metadata
- [ ] `NamespaceDifferentialTracker` — namespace diff tracking

**Mapped:**
- `CodeDOM/CodeUsing.cs::class::CodeUsing`
- `CodeDOM/CodeDocumentation.cs::class::CodeDocumentation`
- `CodeDOM/DiscriminatorInformation.cs::class::DiscriminatorInformation`
- `CodeDOM/DeprecationInformation.cs::class::DeprecationInformation`
- `CodeDOM/NamespaceDifferentialTracker.cs::class::NamespaceDifferentialTracker`

---

## 8. OpenAPI Extensions

Extension methods for URL tree, schemas, documents, and operations.

- [ ] `OpenApiUrlTreeNodeExtensions` — URL tree node manipulation (GetNodeNamespaceFromPath, MergeIndexNodes, etc.)
- [ ] `OpenApiSchemaExtensions` — schema manipulation (reference IDs, composed types, format detection)
- [ ] `OpenApiDocumentExtensions` — document-level utilities (inheritance index, API root URL)
- [ ] `OpenApiOperationExtensions` — response/request schema extraction, mime type handling
- [ ] `OpenApiSettingsExtensions` — reader settings configuration

**Mapped:**
- `Extensions/OpenApiUrlTreeNodeExtensions.cs::class::OpenApiUrlTreeNodeExtensions`
- `Extensions/OpenApiSchemaExtensions.cs::class::OpenApiSchemaExtensions`
- `Extensions/OpenApiDocumentExtensions.cs::class::OpenApiDocumentExtensions`
- `Extensions/OpenApiOperationExtensions.cs::class::OpenApiOperationExtensions`
- `Extensions/OpenApiSettingsExtensions.cs::class::OpenApiSettingsExtensions`

---

## 9. Core Pipeline

The main KiotaBuilder pipeline and document loading service.

- [ ] `KiotaBuilder` — core pipeline (CreateUriSpace, CreateSourceModel, CreateRequestBuilderClass)
- [ ] `OpenApiDocumentDownloadService` — document loading from HTTP/file/workspace

**Mapped:**
- `KiotaBuilder.cs::class::KiotaBuilder`
- `OpenApiDocumentDownloadService.cs::class::OpenApiDocumentDownloadService`

---

## 10. Path Segmenters

URL path segmentation interface and shared implementation.

- [ ] `IPathSegmenter` — path segmenter interface
- [ ] `CommonPathSegmenter` — shared path segmentation logic

**Mapped:**
- `PathSegmenters/IPathSegmenter.cs::interface::IPathSegmenter`
- `PathSegmenters/CommonPathSegmenter.cs::class::CommonPathSegmenter`

---

## 11. OpenAPI Native Model (Crystal-only)

Crystal-native OpenAPI model types (replaces `Microsoft.OpenApi` NuGet dependency).
These are not in upstream manifests but are required by the extensions and builder.

- [ ] `OpenApiDocument` — top-level document
- [ ] `OpenApiSchema` — schema definition
- [ ] `OpenApiPathItem` — path item
- [ ] `OpenApiOperation` — operation
- [ ] `OpenApiParameter` — parameter
- [ ] `OpenApiResponse` — response
- [ ] `OpenApiRequestBody` — request body
- [ ] `OpenApiMediaType` — media type
- [ ] `OpenApiLink` — link
- [ ] `OpenApiCallback` — callback
- [ ] `OpenApiSecurityScheme` — security scheme
- [ ] `OpenApiServer` — server
- [ ] `OpenApiTag` — tag
- [ ] `OpenApiReference` — reference
- [ ] `OpenApiComponents` — components container
- [ ] `OpenApiUrlTreeNode` — URL tree node
- [ ] JSON/YAML deserialization — parse OpenAPI JSON/YAML into model

**No upstream manifest entries** (external NuGet dependency in C#)

---

## Implementation Order

1. **OpenAPI Native Model** (prerequisite for everything)
2. **CodeDOM Foundation** (base classes)
3. **CodeDOM Enums** (type discriminators)
4. **CodeDOM Interfaces / Mixins**
5. **CodeDOM Core Types** (classes, methods, properties, parameters, enums)
6. **CodeDOM Advanced Types** (interfaces, functions, constants, indexers)
7. **CodeDOM Type System** (type references, union, intersection)
8. **CodeDOM Utilities** (using, documentation, discriminators, deprecation)
9. **Path Segmenters**
10. **OpenAPI Extensions** (depends on OpenAPI model + CodeDOM)
11. **Core Pipeline** (depends on everything above)

---

## Status

| Feature | Status |
|---|---|
| 1. CodeDOM Foundation | completed |
| 2. CodeDOM Enums | in progress (1/8) |
| 3. CodeDOM Interfaces / Mixins | in progress (2/8) |
| 4. CodeDOM Core Types | in progress (7/8 - CodeFile remaining) |
| 5. CodeDOM Advanced Types | not started |
| 6. CodeDOM Type System | not started |
| 7. CodeDOM Utilities | not started |
| 8. OpenAPI Extensions | not started |
| 9. Core Pipeline | not started |
| 10. Path Segmenters | not started |
| 11. OpenAPI Native Model | not started |

Last updated: 2026-06-11
