require "spec"
require "../src/serde"
require "json"
require "xml"

enum Color
  Red
  Green
  Blue
end

struct WithEnum
  include Serde::Auto
  property name : String
  property color : Color?
  property required_color : Color
end

struct EnumXmlUser
  include Serde::Auto
  property name : String
  property color : Color?
end

# --- RED phase: all specs written, none pass ---

# Serialize trait + JsonSerializer
struct Person
  include Serde::Serialize

  getter name : String
  getter age : Int32

  def initialize(@name : String, @age : Int32)
  end

  def serialize(s : Serde::Serializer) : Nil
    s.write_string("name", @name)
    s.write_i32("age", @age)
  end
end

describe Serde::Serialize do
  it "types can include it" do
    Person.new("A", 1).should be_a(Serde::Serialize)
  end
end

describe Serde::JsonSerializer do
  it "implements Serializer" do
    Serde::JsonSerializer.new.should be_a(Serde::Serializer)
  end

  it "serializes primitives to JSON" do
    s = Serde::JsonSerializer.new
    s.write_string("name", "Alice")
    s.write_i32("age", 30)
    String.new(s.to_bytes).should eq(%({"name":"Alice","age":30}))
  end

  it "serializes nested objects" do
    s = Serde::JsonSerializer.new
    s.write_string("title", "Mr")
    s.write_object("person", Person.new("Bob", 25))
    r = String.new(s.to_bytes)
    r.should contain(%("title":"Mr"))
    r.should contain(%("person":{"name":"Bob","age":25}))
  end

  it "handles nulls and booleans" do
    s = Serde::JsonSerializer.new
    s.write_null("x")
    s.write_bool("y", true)
    String.new(s.to_bytes).should eq(%({"x":null,"y":true}))
  end

  it "handles arrays" do
    s = Serde::JsonSerializer.new
    s.write_string_array("tags", ["a", "b"])
    s.write_i32_array("ids", [1, 2])
    r = String.new(s.to_bytes)
    r.should contain(%("tags":["a","b"]))
    r.should contain(%("ids":[1,2]))
  end
end

# Deserializer + JsonDeserializer
describe Serde::Deserializer do
  it "JsonDeserializer implements it" do
    d = Serde::JsonDeserializer.new(%({"x":1}).to_slice)
    d.should be_a(Serde::Deserializer)
  end
end

describe Serde::JsonDeserializer do
  it "reads fields by name" do
    d = Serde::JsonDeserializer.new(%({"name":"Alice","age":30}).to_slice)
    d.has_field("name").should be_true
    d.read_field("name").read_string.should eq("Alice")
    d.read_field("age").read_i32.should eq(30)
  end

  it "reports field_names" do
    d = Serde::JsonDeserializer.new(%({"a":1,"b":2}).to_slice)
    d.field_names.sort.should eq(["a", "b"])
  end

  it "handles nested deserialization" do
    d = Serde::JsonDeserializer.new(%({"addr":{"city":"NYC"}}).to_slice)
    addr = d.read_field("addr")
    addr.read_field("city").read_string.should eq("NYC")
  end

  it "supports read_object callback" do
    d = Serde::JsonDeserializer.new(%({"x":1,"y":2}).to_slice)
    keys = [] of String
    d.read_object { |k| keys << k }
    keys.sort.should eq(["x", "y"])
  end

  it "reads bools and floats" do
    d = Serde::JsonDeserializer.new(%({"on":true,"score":98.5}).to_slice)
    d.read_field("on").read_bool.should be_true
    d.read_field("score").read_f64.should eq(98.5)
  end
end

# Serde::Auto macro
struct AutoUser
  include Serde::Auto

  getter name : String
  getter age : Int32
  getter active : Bool

  def initialize(@name : String, @age : Int32, @active : Bool)
  end
end

describe Serde::Auto do
  it "auto-generates serialize" do
    u = AutoUser.new("Alice", 30, true)
    s = Serde::JsonSerializer.new
    u.serialize(s)
    r = String.new(s.to_bytes)
    r.should contain(%("name":"Alice"))
    r.should contain(%("age":30))
    r.should contain(%("active":true))
  end

  it "auto-generates from_json via PullParser" do
    u = AutoUser.from_json(%({"name":"Bob","age":25,"active":false}))
    u.name.should eq("Bob")
    u.age.should eq(25)
    u.active.should be_false
  end

  it "auto-generates to_json matching stdlib pattern" do
    u = AutoUser.new("Carol", 40, true)
    r = String.build { |io| JSON.build(io) { |j| u.to_json(j) } }
    r.should contain(%("name":"Carol"))
    r.should contain(%("age":40))
    r.should contain(%("active":true))
  end

  it "respects @[Serde::Field] key annotation" do
    # Uses annotated struct at top level
    u = AnnotatedUser.from_json(%({"full_name":"Dave","age":50}))
    u.name.should eq("Dave")
    u.age.should eq(50)
  end

  it "respects @[Serde::Field] ignore annotation" do
    u = AnnotatedUser.new("Eve", 60, "secrets")
    s = Serde::JsonSerializer.new
    u.serialize(s)
    String.new(s.to_bytes).should_not contain("internal")
  end
end

# Annotated struct for testing
struct AnnotatedUser
  include Serde::Auto

  @[Serde::Field(key: "full_name")]
  getter name : String

  getter age : Int32

  @[Serde::Field(ignore: true)]
  getter internal_id : String = ""

  def initialize(@name : String, @age : Int32, @internal_id : String = "")
  end
end

# Registry
describe Serde::Registry do
  it "maps content-type to serializer" do
    r = Serde::Registry.new
    r.register_serializer("application/json", -> : Serde::Serializer { Serde::JsonSerializer.new })
    r.serializer_for("application/json").should be_a(Serde::Serializer)
  end

  it "maps content-type to deserializer" do
    r = Serde::Registry.new
    r.register_deserializer("application/json", ->(b : Bytes) : Serde::Deserializer { Serde::JsonDeserializer.new(b) })
    r.deserializer_for("application/json", %({"x":1}).to_slice).should be_a(Serde::Deserializer)
  end

  it "raises for unregistered type" do
    r = Serde::Registry.new
    expect_raises(ArgumentError) { r.serializer_for("text/yaml") }
  end
end

# XML serialization + deserialization

struct XmlAddr
  include Serde::Serialize
  getter city : String

  def initialize(@city); end

  def serialize(s : Serde::Serializer) : Nil
    s.write_string("city", @city)
  end
end

struct XmlUser
  include Serde::Auto
  getter name : String
  getter age : Int32
  getter active : Bool

  def initialize(@name, @age, @active); end
end

describe Serde::XmlSerializer do
  it "implements Serializer" do
    Serde::XmlSerializer.new.should be_a(Serde::Serializer)
  end

  it "serializes primitives to XML" do
    s = Serde::XmlSerializer.new
    s.write_string("name", "Alice")
    s.write_i32("age", 30)
    s.write_bool("active", true)
    r = String.new(s.to_bytes)
    r.should contain("<name>Alice</name>")
    r.should contain("<age>30</age>")
    r.should contain("<active>true</active>")
  end

  it "serializes nested objects" do
    s = Serde::XmlSerializer.new
    s.write_string("title", "Mr")
    s.write_object("address", XmlAddr.new("NYC"))
    r = String.new(s.to_bytes)
    r.should contain("<title>Mr</title>")
    r.should contain("<address><city>NYC</city></address>")
  end

  it "omits null elements" do
    s = Serde::XmlSerializer.new
    s.write_null("empty")
    s.write_string("name", "test")
    r = String.new(s.to_bytes)
    r.should_not contain("empty")
    r.should contain("<name>test</name>")
  end

  it "supports external IO" do
    io = IO::Memory.new
    s = Serde::XmlSerializer.new(io)
    s.write_string("x", "y")
    s.to_io
    io.rewind
    io.gets_to_end.should contain("<x>y</x>")
  end
end

describe Serde::XmlDeserializer do
  it "implements Deserializer" do
    d = Serde::XmlDeserializer.new("<root><x>1</x></root>".to_slice)
    d.should be_a(Serde::Deserializer)
  end

  it "reads fields by name" do
    d = Serde::XmlDeserializer.new("<root><name>Alice</name><age>30</age></root>".to_slice)
    d.read_field("name").read_string.should eq("Alice")
    d.read_field("age").read_i32.should eq(30)
  end

  it "reports field names" do
    d = Serde::XmlDeserializer.new("<root><a>1</a><b>2</b></root>".to_slice)
    d.field_names.sort.should eq(["a", "b"])
  end

  it "handles nested elements" do
    d = Serde::XmlDeserializer.new("<root><addr><city>NYC</city></addr></root>".to_slice)
    d.read_field("addr").read_field("city").read_string.should eq("NYC")
  end

  it "supports read_object callback" do
    d = Serde::XmlDeserializer.new("<root><a>1</a><b>2</b></root>".to_slice)
    keys = [] of String
    d.read_object { |k| keys << k }
    keys.sort.should eq(["a", "b"])
  end
end

describe "Serde::Auto from_xml" do
  it "auto-derives from_xml via XML::Reader" do
    u = XmlUser.from_xml("<root><name>Bob</name><age>25</age><active>true</active></root>")
    u.name.should eq("Bob")
    u.age.should eq(25)
    u.active.should be_true
  end

  it "handles missing fields with defaults" do
    u = XmlUser.from_xml("<root><name>Eve</name></root>")
    u.name.should eq("Eve")
    u.age.should eq(0)
    u.active.should be_false
  end
end

struct NilableXmlUser
  include Serde::Auto
  property name : String?
  property age : Int32?
  property active : Bool?
end

describe "Serde::Auto from_xml with nilable" do
  it "deserializes nilable fields from XML" do
    u = NilableXmlUser.from_xml("<root><name>Bob</name><age>25</age><active>true</active></root>")
    u.name.should eq("Bob")
    u.age.should eq(25)
    u.active.should eq(true)
  end

  it "handles missing nilable fields" do
    u = NilableXmlUser.from_xml("<root><name>Eve</name></root>")
    u.name.should eq("Eve")
    u.age.should be_nil
    u.active.should be_nil
  end
end

# YAML from_yaml

struct YamlAutoUser
  include Serde::Auto
  getter name : String
  getter age : Int32

  def initialize(@name, @age); end
end

describe "Serde::Auto from_yaml" do
  it "auto-derives from_yaml" do
    u = YamlAutoUser.from_yaml("name: Alice\nage: 30\n")
    u.name.should eq("Alice")
    u.age.should eq(30)
  end

  it "handles missing fields" do
    u = YamlAutoUser.from_yaml("name: Bob\n")
    u.name.should eq("Bob")
    u.age.should eq(0)
  end
end

struct NilableYamlUser
  include Serde::Auto
  property name : String?
  property age : Int32?
  property active : Bool?
end

describe "Serde::Auto from_yaml with nilable" do
  it "deserializes nilable fields from YAML" do
    u = NilableYamlUser.from_yaml("name: Bob\nage: 25\nactive: true")
    u.name.should eq("Bob")
    u.age.should eq(25)
    u.active.should eq(true)
  end

  it "handles missing nilable fields in YAML" do
    u = NilableYamlUser.from_yaml("name: Eve")
    u.name.should eq("Eve")
    u.age.should be_nil
    u.active.should be_nil
  end
end

# Discriminator

abstract class Shape
  include Serde::Auto
  use_discriminator "kind", {circle: Circle, square: Square}

  getter kind : String = ""
end

class Circle < Shape
  include Serde::Auto
  getter radius : Float64 = 0.0
end

class Square < Shape
  include Serde::Auto
  getter side : Int32 = 0
end

describe "Serde discriminator" do
  it "deserializes polymorphic JSON via type field" do
    c = Shape.from_json(%({"kind":"circle","radius":5.0}))
    c.should be_a(Circle)
    c.as(Circle).radius.should eq(5.0)
  end

  it "deserializes alternate discriminator value" do
    s = Shape.from_json(%({"kind":"square","side":10}))
    s.should be_a(Square)
    s.as(Square).side.should eq(10)
  end

  it "raises on unknown discriminator value" do
    expect_raises(Exception, /discriminator/) do
      Shape.from_json(%({"kind":"triangle"}))
    end
  end

  describe "Serde::Auto with enum types" do
    it "deserializes nilable enum (some)" do
      obj = WithEnum.from_json(%({"name":"test","color":"Green","required_color":"Blue"}))
      obj.name.should eq("test")
      obj.color.should eq(Color::Green)
      obj.required_color.should eq(Color::Blue)
    end

    it "deserializes nilable enum (null)" do
      obj = WithEnum.from_json(%({"name":"test","color":null,"required_color":"Red"}))
      obj.name.should eq("test")
      obj.color.should be_nil
      obj.required_color.should eq(Color::Red)
    end

    it "round-trips enum via to_json -> from_json" do
      original = WithEnum.from_json(%({"name":"test","color":"Green","required_color":"Blue"}))
      json = original.to_json
      restored = WithEnum.from_json(json)
      restored.name.should eq("test")
      restored.color.should eq(Color::Green)
      restored.required_color.should eq(Color::Blue)
    end

    it "deserializes enum via deserialize (Deserializer path)" do
      body = %({"name":"test","color":"Green","required_color":"Blue"})
      deser = Serde::JsonDeserializer.new(body.to_slice)
      obj = WithEnum.deserialize(deser)
      obj.name.should eq("test")
      obj.color.should eq(Color::Green)
      obj.required_color.should eq(Color::Blue)
    end

    it "serializes enum to JSON" do
      obj = WithEnum.from_json(%({"name":"test","color":"Green","required_color":"Blue"}))
      json = obj.to_json
      json.should contain(%("color":"green"))
      json.should contain(%("required_color":"blue"))
    end
  end

  describe "Serde::Auto serialize nilable and enum" do
    it "serializes nilable Int32 to JSON (some)" do
      obj = NilableTypes.from_json(%({"name":"x","age":42,"active":true,"score":1.5}))
      json = obj.to_json
      json.should contain(%("age":42))
    end

    it "serializes nilable Int32 to JSON (nil emitted as null)" do
      obj = NilableTypes.from_json(%({"name":"x","age":null,"active":null,"score":null}))
      json = obj.to_json
      json.should contain(%("name":"x"))
      json.should contain(%("age":null))
      json.should contain(%("active":null))
      json.should contain(%("score":null))
    end
  end

  describe "Serde::Auto from_xml with enums" do
    it "deserializes enum from XML" do
      u = EnumXmlUser.from_xml("<root><name>test</name><color>Green</color></root>")
      u.name.should eq("test")
      u.color.should eq(Color::Green)
    end
  end

  describe "Serde::Auto to_yaml with nilable" do
    it "serializes nilable types to YAML" do
      obj = NilableTypes.from_json(%({"name":"test","age":30}))
      yaml = obj.to_yaml
      yaml.should contain("name: test")
      yaml.should contain("age: 30")
    end
  end
end

# Remaining format specs

describe Serde::TextSerializer do
  it "writes strings directly" do
    s = Serde::TextSerializer.new
    s.write_string("v", "hello")
    String.new(s.to_bytes).should eq("hello")
  end

  it "writes integers as strings" do
    s = Serde::TextSerializer.new
    s.write_i32("v", 42)
    String.new(s.to_bytes).should eq("42")
  end
end

describe Serde::FormSerializer do
  it "writes key=value pairs" do
    s = Serde::FormSerializer.new
    s.write_string("name", "Alice")
    s.write_i32("age", 30)
    String.new(s.to_bytes).should eq("name=Alice&age=30")
  end
end

describe Serde::MultipartSerializer do
  it "writes multipart boundaries" do
    s = Serde::MultipartSerializer.new
    s.write_string("field", "value")
    r = String.new(s.to_bytes)
    r.should contain("Content-Disposition: form-data; name=\"field\"")
    r.should contain("value")
  end
end

describe Serde::YamlSerializer do
  it "writes YAML key-value pairs" do
    s = Serde::YamlSerializer.new
    s.write_string("name", "Alice")
    s.write_i32("age", 30)
    r = String.new(s.to_bytes)
    r.should contain("name: Alice")
    r.should contain("age: 30")
  end

  it "handles nested objects with indentation" do
    s = Serde::YamlSerializer.new
    s.write_string("title", "Mr")
    s.write_object("user", XmlAddr.new("NYC"))
    r = String.new(s.to_bytes)
    r.should contain("title: Mr")
    r.should contain("user:")
    r.should contain("  city: NYC")
  end
end

# Auto-derive for all format serializers
struct AllFormats
  include Serde::Auto
  getter name : String
  getter age : Int32

  def initialize(@name, @age); end
end

describe "Serde::Auto multi-format serialization" do
  it "serializes to JSON" do
    u = AllFormats.new("Alice", 30)
    s = Serde::JsonSerializer.new; u.serialize(s)
    String.new(s.to_bytes).should contain(%("name":"Alice"))
  end

  it "serializes to XML" do
    u = AllFormats.new("Bob", 25)
    s = Serde::XmlSerializer.new; u.serialize(s)
    String.new(s.to_bytes).should contain("<name>Bob</name>")
  end

  it "serializes to YAML" do
    u = AllFormats.new("Carol", 40)
    s = Serde::YamlSerializer.new; u.serialize(s)
    String.new(s.to_bytes).should contain("name: Carol")
  end
end

# after_initialize hook

struct HookUser
  include Serde::Auto
  getter name : String
  getter age : Int32

  def initialize(@name, @age); end

  protected def after_initialize
    @name = @name.upcase
  end
end

describe "Serde::Auto after_initialize" do
  it "calls after_initialize after JSON deserialization" do
    u = HookUser.from_json(%({"name":"alice","age":30}))
    u.name.should eq("ALICE")
    u.age.should eq(30)
  end

  it "calls after_initialize after XML deserialization" do
    u = HookUser.from_xml("<root><name>bob</name><age>25</age></root>")
    u.name.should eq("BOB")
  end

  it "calls after_initialize after YAML deserialization" do
    u = HookUser.from_yaml("name: carol\nage: 40\n")
    u.name.should eq("CAROL")
  end
end

# Unmapped (additional data)

struct UnmappedUser
  include Serde::Auto
  include Serde::Unmapped

  getter name : String

  def initialize(@name : String); end
end

describe "Serde::Unmapped" do
  it "captures unknown JSON fields in json_unmapped" do
    u = UnmappedUser.from_json(%({"name":"Alice","extra":42,"color":"blue"}))
    u.name.should eq("Alice")
    u.json_unmapped.has_key?("extra").should be_true
    u.json_unmapped["extra"].raw.should eq(42)
  end

  it "re-emits unknown fields on to_json serialization" do
    u = UnmappedUser.from_json(%({"name":"Bob","extra":99}))
    j = String.build { |io| JSON.build(io) { |b| u.to_json(b) } }
    j.should contain(%("name":"Bob"))
    j.should contain(%("extra":99))
  end
end

struct NilableTypes
  include Serde::Auto

  property name : String
  property age : Int32?
  property active : Bool?
  property score : Float64?
end

describe "Serde::Auto with nilable types" do
  it "deserializes nilable Int32 (null)" do
    obj = NilableTypes.from_json(%({"name":"test","age":null,"active":null,"score":null}))
    obj.name.should eq("test")
    obj.age.should be_nil
    obj.active.should be_nil
    obj.score.should be_nil
  end

  it "deserializes nilable Bool (true)" do
    obj = NilableTypes.from_json(%({"name":"test","age":25,"active":true,"score":3.14}))
    obj.name.should eq("test")
    obj.age.should eq(25)
    obj.active.should eq(true)
    obj.score.should eq(3.14)
  end

  it "serializes nilable types to JSON" do
    obj = NilableTypes.from_json(%({"name":"test","age":30,"active":false,"score":2.5}))
    json = obj.to_json
    json.should contain(%("name":"test"))
    json.should contain(%("age":30))
    json.should contain(%("active":false))
    json.should contain(%("score":2.5))
  end
end
