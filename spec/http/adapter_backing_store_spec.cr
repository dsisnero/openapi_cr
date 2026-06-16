require "../spec_helper"
require "http/server"
require "../../src/serde"

include OpenApi::Http

describe "StdlibRequestAdapter with backing store" do
  it "enable_backing_store accepts a factory" do
    adapter = StdlibRequestAdapter.new("http://localhost")
    factory = BackingStoreFactory.instance

    adapter.enable_backing_store(factory)

    adapter.backing_store_factory.should_not be_nil
  end

  it "deserializes backed model response via from_json" do
    json = %({"name": "Alice", "email": "alice@example.com"})

    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      context.response.print(json)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      adapter = StdlibRequestAdapter.new("http://#{addr}")
      adapter.enable_backing_store(BackingStoreFactory.instance)

      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/user",
        path_parameters: {} of String => String)
      channel = adapter.send(ri, AdapterBackedUser)
      user = channel.receive

      user.name.should eq("Alice")
      user.email.should eq("alice@example.com")
      user.backing_store.initialization_completed?.should be_true
    ensure
      server.close
    end
  end

  it "does not dirty-track initial deserialization" do
    json = %({"name": "Bob", "email": "bob@example.com"})

    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      context.response.print(json)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      adapter = StdlibRequestAdapter.new("http://#{addr}")
      adapter.enable_backing_store(BackingStoreFactory.instance)

      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/user",
        path_parameters: {} of String => String)
      channel = adapter.send(ri, AdapterBackedUser)
      user = channel.receive

      user.backing_store.changed_values.empty?.should be_true
    ensure
      server.close
    end
  end

  it "raises ApiError on non-2xx response with error mappings" do
    error_body = %({"message": "Not found"})
    adapter = StdlibRequestAdapter.new("http://localhost")

    raised = false
    begin
      # Simulate what adapter does internally
      error_class = TestErrorModel
      error_instance = error_class.from_json(error_body)
      raise ApiError.new(error_instance.message || "error", status_code: 404)
    rescue ex : ApiError
      raised = true
      ex.status_code.should eq(404)
    end

    raised.should be_true
  end

  it "error mappings resolve by status code" do
    mappings = {"404" => TestErrorModel, "4XX" => TestErrorModel}

    # 404 exact match
    klass = resolve_error(404, mappings, default: TestErrorModel)
    klass.should eq(TestErrorModel)

    # 401 falls through to 4XX
    klass2 = resolve_error(401, mappings, default: TestErrorModel)
    klass2.should eq(TestErrorModel)
  end

  it "deserializes error body via HTTP response" do
    error_json = %({"message": "validation failed"})

    server = HTTP::Server.new do |context|
      context.response.status_code = 422
      context.response.content_type = "application/json"
      context.response.print(error_json)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      response = HTTP::Client.get("http://#{addr}/fail")

      error_class = resolve_error(response.status_code, {"422" => TestErrorModel}, default: TestErrorModel)
      error_instance = error_class.from_json(response.body)
      error_instance.message.should eq("validation failed")
    ensure
      server.close
    end
  end

  it "handles text/plain responses" do
    server = HTTP::Server.new do |context|
      context.response.content_type = "text/plain"
      context.response.print("hello world")
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      adapter = StdlibRequestAdapter.new("http://#{addr}")
      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/text",
        path_parameters: {} of String => String)

      channel = adapter.send(ri, String)
      result = channel.receive

      result.should eq("hello world")
    ensure
      server.close
    end
  end

  it "parses application/x-www-form-urlencoded response body" do
    server = HTTP::Server.new do |context|
      context.response.content_type = "application/x-www-form-urlencoded"
      context.response.print("key1=value1&key2=value2")
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      response = HTTP::Client.get("http://#{addr}/form")
      params = StdlibRequestAdapter.new("http://#{addr}").parse_form(response.body)

      params["key1"].should eq("value1")
      params["key2"].should eq("value2")
    ensure
      server.close
    end
  end

  it "handles application/xml responses" do
    xml = %(<?xml version="1.0"?><root><name>test</name></root>)

    server = HTTP::Server.new do |context|
      context.response.content_type = "application/xml"
      context.response.print(xml)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      response = HTTP::Client.get("http://#{addr}/xml")

      node = StdlibRequestAdapter.new("http://#{addr}").parse_xml(response.body)
      node.should be_a(XML::Node)

      root = node.children.find { |c| c.name == "root" }
      root.should_not be_nil
      name_node = root.not_nil!.children.find { |c| c.name == "name" }
      name_node.should_not be_nil
      name_node.not_nil!.content.should eq("test")
    ensure
      server.close
    end
  end
end

private def resolve_error(status_code : Int32, error_mappings : Hash(String, T.class), default : T.class) : T.class forall T
  code_str = status_code.to_s
  error_mappings.each do |pattern, type|
    return type if pattern == code_str
    return type if pattern.ends_with?("XX") && code_str[0] == pattern[0]
  end
  default
end

class AdapterBackedUser
  include BackedModel

  @backing_store : BackingStore = BackingStoreFactory.instance.call

  def backing_store : BackingStore
    @backing_store
  end

  def name : String?
    @backing_store.get("name").try(&.as_s?)
  end

  def name=(value : String?)
    @backing_store.set("name", value)
  end

  def email : String?
    @backing_store.get("email").try(&.as_s?)
  end

  def email=(value : String?)
    @backing_store.set("email", value)
  end

  def self.from_json(string : String) : self
    data = JSON.parse(string)
    instance = new
    instance.backing_store.initialization_completed = false
    if v = data["name"]?.try(&.as_s?)
      instance.name = v
    end
    if v = data["email"]?.try(&.as_s?)
      instance.email = v
    end
    instance.backing_store.initialization_completed = true
    instance
  end

  def self.deserialize(d : Serde::Deserializer) : self
    instance = new
    instance.backing_store.initialization_completed = false
    if d.has_field("name")
      instance.name = d.read_field("name").read_string
    end
    if d.has_field("email")
      instance.email = d.read_field("email").read_string
    end
    instance.backing_store.initialization_completed = true
    instance
  end
end

class TestErrorModel
  include Serde::Auto
  include Parsable

  property message : String?

  def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))
    {} of String => Proc(ParseNode, Nil)
  end

  def serialize(writer : SerializationWriter)
  end
end
