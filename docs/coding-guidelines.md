# Coding Guidelines

## Style

- Follow Crystal [official style guide](https://crystal-lang.org/reference/conventions/coding_style.html)
- Run `make format` before committing — this auto-formats all code
- Run `make lint` to catch style violations and warnings

## Naming

| Context | Convention | Example |
|---|---|---|
| Classes/Modules | PascalCase | `KiotaBuilder`, `CodeRenderer` |
| Methods/Variables | snake_case | `resolve_type_for_schema` |
| Constants | UPPER_SNAKE | `DEFAULT_LABEL` |
| File names | snake_case | `code_renderer.cr` |
| Enum members | PascalCase | `Success::NoContent` |

## Porting from C# (Kiota)

- Preserve upstream semantics exactly — same parameter order, edge cases, error behavior
- Map `List<T>` → `Array(T)`, `Dictionary<K,V>` → `Hash(K,V)`
- Map `async/await` → `Channel` / fibers
- Map `null` → `nil`, `nullable` → nilable types (`T?`)
- Use `Serde::Auto` instead of `JSON::Serializable` for model types

### Language Mapping (C# → Crystal)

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

### Common Patterns

- Use `Bytes` (`Slice(UInt8)`) for binary data, not `String`
- Preserve numeric types explicitly where behavior depends on signedness/range
- Map C# `Dictionary<K, V>` to Crystal `Hash(K, V)`
- Map C# `List<T>` to Crystal `Array(T)`
- Map C# `HashSet<T>` to Crystal `Set(T)`
- Use `JSON::Serializable` and `YAML::Serializable` for model types
- Prefer composition over inheritance where C# uses multiple interface inheritance

## Documentation

- Multi-line descriptions must have each line prefixed with `#`
- Enum option names with spaces/apostrophes are sanitized by `to_pascal_case`
- Path parameter serialization names use percent-encoded URL template format
- Link user-facing behavior from `README.md` into the relevant file under `docs/`.
- Document generated-client usage with the short namespace factory name (for example, `Users.get_query_parameters`) instead of a generated implementation class name.

## Commits

- Atomic commits with descriptive messages
- Reference upstream kiota behavior where applicable
- Run `make test` before committing
- Porting features use the `port:` prefix, upstream revision, and gate results
  described in [AGENTS.md](../AGENTS.md)
