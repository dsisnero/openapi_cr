# Testing

## Running Tests

```bash
make test       # Full suite
crystal spec spec/serde_spec.cr   # Run a specific file
crystal spec spec/serde_spec.cr:123  # Run a specific example
```

## Test Structure

```
spec/
├── codegen/           # CodeDOM writer & renderer specs
│   ├── writer_spec.cr         # PropertyWriter, MethodWriter, ClassWriter
│   ├── require_spec.cr        # Cross-file require resolution
│   ├── require_resolution_spec.cr  # Integration-level require tests
│   └── paging_spec.cr         # Paging loop generation
├── http/              # HTTP adapter & auth specs
│   ├── url_template_path_spec.cr   # Percent-encoded path parameters
│   ├── url_template_query_spec.cr  # Query parameter expansion
│   ├── auth_integration_spec.cr    # Auth provider integration
│   └── ...
├── serde_spec.cr      # Serde::Auto serialization/deserialization
├── cli_spec.cr        # CLI integration tests
└── ...
```

## TDD Approach

All new features follow red-green-refactor:
1. **RED** — Write a failing spec that demonstrates the bug or missing behavior
2. **GREEN** — Fix the code so the spec passes
3. **REFACTOR** — Clean up, ensure no regressions

## Key Test Areas

- **Codegen writers** — Verify correct Crystal code generation for models, methods, properties
- **Require resolution** — Test cross-file `require` insertion with complex types, cycles
- **Collection types** — `Array(Contact)` not `Array(JSON::Any)`
- **Paging** — Inherited `odata_next_link`, spawn-based page collection
- **Serde** — JSON/XML/YAML round-trip for nilable, enums, arrays, nested objects
- **Path parameters** — Percent-encoded URL template resolution
- **OData query parameters** — encoded placeholders such as `{?%24top}` resolve from `$top` and emit the correct wire key
- **Generated query factories** — namespace helpers expose concise typed query-parameter construction
