# Serialization Architecture Plan

Upstream: kiota `ISerializationWriter` / `IParseNode` pattern (C#)
Target: Crystal-native serialization with `JSON::Serializable` idioms

---

## Problem

Kiota uses a runtime-polymorphic serialization interface (`ISerializationWriter` / `IParseNode`) with 15+ typed methods per interface. Crystal uses compile-time macro-based serialization (`JSON::Serializable`). These paradigms are in tension — a faithful port would be verbose and fight Crystal idioms, while a Crystal-native approach deviates from upstream.

**Current state:**
- Abstract interfaces: `SerializationWriter`, `ParseNode`, `SerializationWriterFactory`, `ParseNodeFactory`
- Registries: `SerializationWriterFactoryRegistry`, `ParseNodeFactoryRegistry` (done)
- Adapter accepts factory registries but doesn't use them for dispatch
- Models use `JSON::Serializable` / manual `from_json` / `to_json` (no `serialize(SerializationWriter)`)
- Request bodies: pre-serialized by generated code, sent as raw `Bytes`
- Response parsing: hardcoded `T.from_json(response.body)` in adapter

---

## Option A: Full Port (faithful to upstream)

Implement every `SerializationWriter` / `ParseNode` method for each format.

```
JsonParseNode     — 15+ methods, manually writing/reading each JSON type
JsonSerializationWriter — 15+ methods, building JSON field-by-field
TextParseNode     — 15+ methods, parsing text into typed values
TextSerializationWriter — 15+ methods, building text output
FormParseNode     — 15+ methods
FormSerializationWriter — 15+ methods
MultipartSerializationWriter — 15+ methods
XmlParseNode      — 15+ methods
```

Models would need `get_field_deserializers : Hash(String, Proc(ParseNode, Nil))` and `serialize(writer : SerializationWriter)` — replacing Crystal's `JSON::Serializable` entirely.

### Pros
- Faithful to upstream — easy parity tracking
- Uniform interface for all formats
- Full content-type dispatch through factory pattern
- Upstream tests can be ported directly

### Cons
- **~200+ methods** to implement across all formats
- `get_field_deserializers` is awkward in Crystal (no reflection, requires hand-written field mapping per model)
- Fights Crystal idioms — users expect `JSON::Serializable` and property macros
- Generated code gets significantly larger (serialize + deserialize methods per model)
- No reuse of Crystal stdlib's JSON/XML parsing optimizations
- `ParseNode` generic methods (`get_object_value(T)`) have compilation issues with `include` (already hit this)

---

## Option B: Hybrid — ParseNode delegates to from_json, Writer wraps JSON::Builder

Keep Crystal's `JSON::Serializable` for models. Implement `ParseNode` / `SerializationWriter` as adapter-layer abstractions that delegate to Crystal's native facilities.

### B1: ParseNode delegates to from_json (roundtrip)

```crystal
class JsonParseNode
  include ParseNode
  @node : JSON::Any

  def get_object_value(type : Parsable.class) : Parsable
    # Roundtrip: JSON::Any → JSON string → model.from_json
    type.from_json(@node.to_json).as(Parsable)
  end

  def get_string_value : String?
    @node.as_s?
  end

  def get_child_node(key : String) : ParseNode
    JsonParseNode.new(@node[key])
  end
  # ... 10 more primitive accessors delegated to JSON::Any
end
```

```crystal
class JsonSerializationWriter
  include SerializationWriter
  @builder : JSON::Builder

  def write_object_value(key : String, value : Parsable?)
    return unless value
    @builder.field(key) { value.to_json(@builder) } # delegates to model's to_json
  end

  def content : Bytes
    @buffer.to_slice
  end
end
```

### B2: ParseNode as structured accessor (no roundtrip)

```crystal
class JsonParseNode
  @node : JSON::Any

  # Direct typed access without roundtrip
  def get_object_value(type : Parsable.class) : Parsable
    hash = @node.as_h
    instance = type.allocate
    # Use type.get_field_deserializers to populate from JSON hash
    type.new(hash)  # if type supports this constructor
  end
end
```

### Pros
- Reuses Crystal's `JSON::Serializable` — generated models unchanged
- Adapter dispatch works through factory pattern
- Smaller implementation surface than Option A
- `JsonParseNode` primitives are thin wrappers over `JSON::Any`
- Non-JSON formats (Text, Form, Multipart) can be added incrementally

### Cons
- Roundtrip (`@node.to_json` → `from_json`) is wasteful for nested objects
- Two parallel paths: `from_json` (direct) vs `ParseNode` (factory dispatch) — duplication
- `ParseNode` has 15+ abstract methods; still need to implement all for each format
- Crystal's `JSON::Serializable` generates `from_json` at compile time, not via the `ParseNode` contract
- Not faithful to upstream `get_field_deserializers` pattern

---

## Option C: Crystal-Native — Minimal Protocol per Format

Drop the universal `SerializationWriter` / `ParseNode` interfaces. Define format-specific protocols that are Crystal-idiomatic.

```crystal
# Core idea: each format has a serializer/deserializer with minimal API
module ContentSerializer(T)
  abstract def content_type : String
  abstract def serialize(value : T) : Bytes
end

module ContentDeserializer(T)
  abstract def content_type : String
  abstract def deserialize(content : Bytes) : T
end

# Registry for content-type → deserializer dispatch
class ContentRegistry(T)
  @deserializers : Hash(String, ContentDeserializer(T))
  @serializers : Hash(String, ContentSerializer(T))

  def deserialize(content_type : String, body : Bytes) : T
    @deserializers[content_type].deserialize(body)
  end
end

# JSON implementation — trivial
class JsonDeserializer(T)
  include ContentDeserializer(T)

  def content_type : String
    "application/json"
  end

  def deserialize(content : Bytes) : T
    T.from_json(String.new(content))
  end
end
```

### Pros
- **Minimal** — 2-3 methods per format implementation
- Crystal-idiomatic — uses `from_json` / `to_json` directly
- No 15+ abstract methods per type
- No roundtrip waste
- Adapter dispatch is simple: `content_type → deserializer → result`
- Easy to add new formats — just implement the protocol
- Types are fully parameterized (`ContentDeserializer(T)` preserves type info)

### Cons
- **Big departure from upstream** — no parity tracking for serialization layer
- Loses field-level introspection (`get_child_node`, `get_field_deserializers`)
- Error handling / discriminator-based deserialization would need a separate mechanism
- No equivalent to kiota's `serialize(ISerializationWriter)` pattern (but we don't use it anyway)
- `ContentDeserializer(T)` binds one deserializer to one type `T` — not polymorphic across models within same format

### Variant C2: Non-generic registry

```crystal
# Type-erased for polymorphic dispatch
module ContentDeserializer
  abstract def content_type : String
  abstract def deserialize(content : Bytes) : Parsable
end
```

This loses type safety but enables a single registry for all model types.

---

## Option D: Keep What Works, Incremental Dispatch

Minimal change. Keep current `SerializationWriter` / `ParseNode` abstract interfaces (already ported). Implement **only** the JSON concretions. Wire adapter dispatch to use factory when available, fall back to `from_json`.

### Key design decisions:
1. `JsonParseNode` wraps `JSON::Any` — `get_object_value` roundtrips via `@node.to_json` → `from_json`
2. `JsonSerializationWriter` wraps `JSON::Builder` — `write_object_value` delegates to model's `to_json`
3. Adapter `parse_response`: if factory registered → `parse_node.get_object_value(type)`, else → `T.from_json(body)`
4. Adapter request body: if writer factory registered → serialize object via writer, else → send raw bytes
5. Models unchanged — no `get_field_deserializers`, no `serialize(SerializationWriter)`

### Pros
- **Incremental** — adds JSON support to factory pattern without breaking anything
- Reuses existing abstract interfaces (already ported)
- Maintains partial upstream parity (interfaces match)
- Other formats can follow the same pattern later
- All existing specs continue to pass

### Cons
- Roundtrip waste (but correct)
- Still 15+ methods per `JsonParseNode` (though most are thin wrappers)
- `ParseNode` generic method compilation issues (already fixed with `Parsable.class`)
- Two deserialization paths (factory vs `from_json`) — technical debt
- Not truly faithful to upstream field-deserializer pattern

---

## Recommendation: **Option D — Incremental Dispatch**

Start with Option D as the fastest path to working content-type negotiation. It:
1. Completes the registry/factory wiring already started
2. Adds `JsonParseNode` + `JsonSerializationWriter` (the primary format)
3. Enables the adapter to use factory dispatch for JSON
4. Keeps all existing model code unchanged

Once the factory pipeline works end-to-end for JSON, evaluate whether to:
- Add Text/Form/Multipart/XML using the same pattern (Option D extended)
- Or refactor to Option C if the 15+ method pattern proves too verbose

### Implementation order (Option D):
1. `JsonParseNode` — wraps `JSON::Any`, delegates `get_object_value` to `from_json`
2. `JsonSerializationWriter` — wraps `JSON::Builder`, delegates `write_object_value` to `to_json`
3. `JsonParseNodeFactory` / `JsonSerializationWriterFactory` — simple factory classes
4. Wire adapter dispatch: `parse_response` uses factory → `get_object_value` when available
5. Wire adapter dispatch: request body serialization via writer factory
6. Test end-to-end with HTTP server mocks

---

## Appendix: kiota Interface Reference

```
SerializationWriter:                ParseNode:
  write_string_value(key, value)      get_string_value → String?
  write_bool_value(key, value)        get_bool_value → Bool?
  write_int32_value(key, value)       get_int32_value → Int32?
  write_int64_value(key, value)       get_int64_value → Int64?
  write_float32_value(key, value)     get_float32_value → Float32?
  write_float64_value(key, value)     get_float64_value → Float64?
  write_uuid_value(key, value)        get_uuid_value → UUID?
  write_time_value(key, value)        get_time_value → Time?
  write_date_only_value(key, value)   get_date_only_value → Time?
  write_time_only_value(key, value)   get_time_only_value → Time::Span?
  write_duration_value(key, value)    get_duration_value → Time::Span?
  write_byte_array_value(key, value)  get_byte_array_value → Bytes?
  write_object_value(key, value)      get_object_value(type) → Parsable
  write_collection_of_object_values   get_collection_of_object_values(type) → Array(Parsable)
  write_collection_of_primitive_values get_collection_of_primitive_values → Array(Union)
  write_any_value(key, value)         get_child_node(key) → ParseNode
  content → Bytes
  close
```

vs Crystal-native per format:

```
JsonDeserializer.deserialize(Bytes) → T     # calls T.from_json internally
JsonSerializer.serialize(T) → Bytes          # calls value.to_json internally
```
