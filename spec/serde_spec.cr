require "spec"
require "../src/serde"
require "json"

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
