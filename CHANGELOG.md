# Changelog

## Unreleased

### Generated Client API
- Add namespace-level typed query-parameter factories such as
  `Me::Messages.get_query_parameters`, avoiding direct construction of generated
  query-parameter implementation classes.
- Resolve percent-encoded OpenAPI query-template names before lookup, so OData
  properties such as `$top`, `$select`, and `$count` serialize correctly.

### Documentation
- Add generated-client and authentication guides, linked from the README.
- Document the Microsoft Graph messages smoke test, `$count=true`, `$top`,
  `@odata.count`, device-code login, and static-token expiry behavior.

## 0.2.0 (2026-06-28)

### Crystal 1.20 Compatibility
- Fix `Reference#initialize` compile error by changing `Hash(String, Object.class)` → `Hash(String, ApiError.class)` in request adapter signatures and adding manual JSON deserialization to `ApiError`.

### Error Handling
- Add `Success::NoContent` enum replacing `nil` as the void success marker in `Channel(Success)`. `receive?` now returns a truthy value on success for `send_no_content`/`send_primitive`.
- Split `send`/`send_collection`/`send_no_content` into overloads with generic error-type parameter `E`, supporting generated error mappings with custom model types (e.g., `ODataError`).

### Codegen: Collection Types
- Fix `resolve_type_name` and related writers to use `collection?` (both `Array` + `Complex` collection kinds) instead of `array?` (primitives only). Object collections like `Array(Contact)` now resolve correctly instead of falling back to `Array(JSON::Any)`.
- Remove `"array"` → `"Array(JSON::Any)"` hardcode from `CrystalConventions.crystal_type`.

### Codegen: Schema Resolution
- Add `unwrap_lonely_nullable_any_of` — ports Kiota's "lonely nullable" unwrapping for `anyOf` schemas with a single meaningful type plus nullable fallback (e.g., `emailAddresses: [{$ref, {nullable, type:object}}]`).
- Fix `semantically_meaningful?` to recognize schemas with `any_of`/`one_of`/`all_of` as meaningful, enabling proper array item type resolution.
- Add `nullable` property to `OpenApiSchema` model for OpenAPI 3.0 nullable support.

### Codegen: Path Parameters
- Set `serialization_name` on path parameters to the sanitized percent-encoded name (e.g., `contact%2Did`) matching the URL template placeholder, fixing DELETE operations on parameterized routes.

### Codegen: Paging
- Fix `paging_next_link_property` to traverse inherited properties (e.g., `BaseCollectionPaginationCountResponse.odata_next_link`), enabling auto-pagination for all collection endpoints.
- Fix paging loop to spawn a fiber collecting all pages into a fresh result channel, preventing caller hang from consuming the original channel.
- Fix paging condition to check `!nlink.empty?` (avoid infinite loop on empty-string nextLink).
- Nil-safe page merging via `try` blocks.

### Codegen: Requires/Imports
- Fix `add_type_ref_with_ns` to collect requires for complex collection element types (array of objects).
- Add `creates_cycle?` with exact-match detection to skip circular requires in inheritance chains (child extends parent) while allowing bidirectional property references.
- Sort files by inheritance depth so derived classes are processed first, ensuring inheritance requires are added.

### Codegen: Refiner
- `convert_property_names` and related refiners now preserve existing `serialization_name` instead of overwriting it, fixing serialization keys for special characters (`@`, `.` in `@odata.nextLink`).

### Serialization (Serde)
- `to_json` skips empty arrays/collections in addition to nil values, preventing empty `[]` arrays from being emitted in POST bodies.
- Fix nilable Int32 serialization test expectations.

### Examples
- Add `examples/create_contacts.cr` — creates 100 test contacts via MS Graph.
- Add `examples/list_contacts.cr` — lists contacts with typed model access.
- Add `examples/cleanup_contacts.cr` — finds and deletes contacts by filter.
- All examples use `ApiClient.with_pat` for auth and support pagination.

### Dev
- `make examples` builds generator in `--release` mode for faster regeneration.
- Add `spec/http/url_template_path_spec.cr` for percent-encoded path parameter resolution.
- Expand `spec/codegen/require_spec.cr` and `spec/codegen/writer_spec.cr` with TDD coverage for collection types, union types, paging, and cycle detection.
- 699 specs total (0 failures).
- Add `examples/github_example.cr` — lists repos and pull requests via GitHub API.

### Fixes (post-0.2.0)
- Fix multi-line documentation: prefix each line with `#` to avoid uncommented text in generated code.
- Fix `to_pascal_case` to handle spaces and apostrophes in enum option names.
- Restore `"array"` → `"Array(JSON::Any)"` fallback in `CrystalConventions.crystal_type` for non-collection array types.
- Fix mixed error types in `error_mappings` by checking type homogeneity.
- Add `.gitignore` with AppleDouble (`._*`) pattern to prevent macOS resource fork corruption.
- Update all documentation: README, architecture, development, testing, coding guidelines, PR workflow.
