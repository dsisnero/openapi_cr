require "../spec_helper"

include OpenApi::Http

class TestSerializationWriter
  include SerializationWriter

  @buffer : String

  def initialize
    @buffer = ""
  end

  def write_string_value(key : String, value : String?)
    @buffer += "str:#{key}=#{value};"
  end

  def write_bool_value(key : String, value : Bool?) : Nil; end

  def write_int32_value(key : String, value : Int32?) : Nil; end

  def write_int64_value(key : String, value : Int64?) : Nil; end

  def write_float32_value(key : String, value : Float32?) : Nil; end

  def write_float64_value(key : String, value : Float64?) : Nil; end

  def write_uuid_value(key : String, value : UUID?) : Nil; end

  def write_time_value(key : String, value : Time?) : Nil; end

  def write_date_only_value(key : String, value : Time?) : Nil; end

  def write_time_only_value(key : String, value : Time::Span?) : Nil; end

  def write_duration_value(key : String, value : Time::Span?) : Nil; end

  def write_byte_array_value(key : String, value : Bytes?) : Nil; end

  def write_object_value(key : String, value : Parsable?) : Nil; end

  def write_collection_of_object_values(key : String, values : Array(Parsable)) : Nil; end

  def write_collection_of_primitive_values(key : String, values : Array(::Union(String | Int32 | Int64 | Float32 | Float64 | Bool))) : Nil; end

  def write_any_value(key : String, value : JSON::Any?) : Nil; end

  def content : Bytes
    @buffer.to_slice
  end

  def close; end

  def buffer
    @buffer
  end
end

class TestSerializationWriterFactory
  include SerializationWriterFactory

  def get_serialization_writer(content_type : String) : SerializationWriter
    TestSerializationWriter.new.as(SerializationWriter)
  end
end

class TestParseNode
  include ParseNode

  @data : JSON::Any

  def initialize(@data : JSON::Any)
  end

  def get_string_value : String?
    @data.as_s?
  end

  def get_bool_value : Bool?
    nil
  end

  def get_int32_value : Int32?
    nil
  end

  def get_int64_value : Int64?
    nil
  end

  def get_float32_value : Float32?
    nil
  end

  def get_float64_value : Float64?
    nil
  end

  def get_uuid_value : UUID?
    nil
  end

  def get_time_value : Time?
    nil
  end

  def get_date_only_value : Time?
    nil
  end

  def get_time_only_value : Time::Span?
    nil
  end

  def get_duration_value : Time::Span?
    nil
  end

  def get_byte_array_value : Bytes?
    nil
  end

  def get_object_value(type : Parsable.class) : Parsable
    type.allocate
  end

  def get_collection_of_object_values(type : Parsable.class) : Array(Parsable)
    [] of Parsable
  end

  def get_collection_of_primitive_values(primitive_type : String) : Array(::Union(String | Int32 | Int64 | Float32 | Float64 | Bool))
    [] of ::Union(String | Int32 | Int64 | Float32 | Float64 | Bool)
  end

  def get_child_node(key : String) : ParseNode
    self.as(ParseNode)
  end
end

class TestParseNodeFactory
  include ParseNodeFactory

  def get_parse_node(content_type : String, content : Bytes) : ParseNode
    str = String.new(content)
    data = JSON.parse(str)
    TestParseNode.new(data).as(ParseNode)
  end
end

describe SerializationWriterFactoryRegistry do
  it "registers and retrieves a factory by exact content type" do
    registry = SerializationWriterFactoryRegistry.new
    factory = TestSerializationWriterFactory.new
    registry.register("application/json", factory.as(SerializationWriterFactory))

    writer = registry.get_serialization_writer("application/json")
    writer.should be_a(SerializationWriter)
  end

  it "raises when no factory is registered for content type" do
    registry = SerializationWriterFactoryRegistry.new

    expect_raises(ArgumentError, /No serialization writer factory registered for content type/) do
      registry.get_serialization_writer("application/xml")
    end
  end

  it "selects correct factory when multiple are registered" do
    registry = SerializationWriterFactoryRegistry.new
    json_factory = TestSerializationWriterFactory.new.as(SerializationWriterFactory)
    registry.register("application/json", json_factory)

    text_factory = TestSerializationWriterFactory.new.as(SerializationWriterFactory)
    registry.register("text/plain", text_factory)

    json_writer = registry.get_serialization_writer("application/json")
    json_writer.should be_a(SerializationWriter)

    text_writer = registry.get_serialization_writer("text/plain")
    text_writer.should be_a(SerializationWriter)
  end

  it "implements SerializationWriterFactory interface" do
    registry = SerializationWriterFactoryRegistry.new
    registry.should be_a(SerializationWriterFactory)
  end

  it "allows overwriting a registered factory" do
    registry = SerializationWriterFactoryRegistry.new
    original = TestSerializationWriterFactory.new.as(SerializationWriterFactory)

    registry.register("application/json", original)
    replacement = TestSerializationWriterFactory.new.as(SerializationWriterFactory)
    registry.register("application/json", replacement)

    registry.get_serialization_writer("application/json").should be_a(SerializationWriter)
  end

  it "delegates to the registered factory to create a writer" do
    registry = SerializationWriterFactoryRegistry.new
    factory = TestSerializationWriterFactory.new.as(SerializationWriterFactory)
    registry.register("application/json", factory)

    writer = registry.get_serialization_writer("application/json")
    writer.should be_a(SerializationWriter)
  end
end

describe ParseNodeFactoryRegistry do
  it "registers and retrieves a factory by exact content type" do
    registry = ParseNodeFactoryRegistry.new
    factory = TestParseNodeFactory.new.as(ParseNodeFactory)
    registry.register("application/json", factory)

    json = %("test")
    node = registry.get_parse_node("application/json", json.to_slice)
    node.should be_a(ParseNode)
    node.get_string_value.should eq("test")
  end

  it "raises when no factory is registered for content type" do
    registry = ParseNodeFactoryRegistry.new

    expect_raises(ArgumentError, /No parse node factory registered for content type/) do
      registry.get_parse_node("application/xml", Bytes.empty)
    end
  end

  it "selects correct factory when multiple are registered" do
    registry = ParseNodeFactoryRegistry.new
    json_factory = TestParseNodeFactory.new.as(ParseNodeFactory)
    registry.register("application/json", json_factory)

    text_factory = TestParseNodeFactory.new.as(ParseNodeFactory)
    registry.register("text/plain", text_factory)

    json = %("json")
    json_node = registry.get_parse_node("application/json", json.to_slice)
    json_node.get_string_value.should eq("json")

    text = %("text")
    text_node = registry.get_parse_node("text/plain", text.to_slice)
    text_node.get_string_value.should eq("text")
  end

  it "implements ParseNodeFactory interface" do
    registry = ParseNodeFactoryRegistry.new
    registry.should be_a(ParseNodeFactory)
  end

  it "allows overwriting a registered factory" do
    registry = ParseNodeFactoryRegistry.new
    original = TestParseNodeFactory.new.as(ParseNodeFactory)

    registry.register("application/json", original)
    replacement = TestParseNodeFactory.new.as(ParseNodeFactory)
    registry.register("application/json", replacement)

    node = registry.get_parse_node("application/json", %("test").to_slice)
    node.should be_a(ParseNode)
  end

  it "delegates to the registered factory to create a parse node" do
    registry = ParseNodeFactoryRegistry.new
    factory = TestParseNodeFactory.new.as(ParseNodeFactory)
    registry.register("application/json", factory)

    json = %("delegate_test")
    node = registry.get_parse_node("application/json", json.to_slice)
    node.should be_a(ParseNode)
  end
end
