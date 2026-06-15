require "../spec_helper"
require "http/server"

include OpenApi::Http

describe "StdlibRequestAdapter with serialization factories" do
  it "accepts parse_node_factory in constructor and exposes it" do
    registry = ParseNodeFactoryRegistry.new
    adapter = StdlibRequestAdapter.new("http://localhost", parse_node_factory: registry)

    adapter.parse_node_factory.should be_a(ParseNodeFactoryRegistry)
    adapter.parse_node_factory.should be(registry)
  end

  it "accepts serialization_writer_factory in constructor and exposes it" do
    registry = SerializationWriterFactoryRegistry.new
    adapter = StdlibRequestAdapter.new("http://localhost", serialization_writer_factory: registry)

    adapter.serialization_writer_factory.should be_a(SerializationWriterFactoryRegistry)
    adapter.serialization_writer_factory.should be(registry)
  end

  it "still raises parse_node_factory when not configured" do
    adapter = StdlibRequestAdapter.new("http://localhost")

    expect_raises(Exception, /parse node factory not configured/) do
      adapter.parse_node_factory
    end
  end

  it "still raises serialization_writer_factory when not configured" do
    adapter = StdlibRequestAdapter.new("http://localhost")

    expect_raises(Exception, /serialization writer factory not configured/) do
      adapter.serialization_writer_factory
    end
  end

  it "uses parse_node_factory for application/json response parsing" do
    json = %({"name": "Alice", "email": "alice@example.com"})

    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      context.response.print(json)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      registry = ParseNodeFactoryRegistry.new
      adapter = StdlibRequestAdapter.new("http://#{addr}", parse_node_factory: registry)
      adapter.enable_backing_store(BackingStoreFactory.instance)

      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/user",
        path_parameters: {} of String => String)
      channel = adapter.send(ri, AdapterBackedUser)
      user = channel.receive

      user.name.should eq("Alice")
      user.email.should eq("alice@example.com")
    ensure
      server.close
    end
  end

  it "uses parse_node_factory for text/plain response parsing" do
    server = HTTP::Server.new do |context|
      context.response.content_type = "text/plain"
      context.response.print("hello world")
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      registry = ParseNodeFactoryRegistry.new
      adapter = StdlibRequestAdapter.new("http://#{addr}", parse_node_factory: registry)

      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/text",
        path_parameters: {} of String => String)
      channel = adapter.send(ri, String)
      result = channel.receive

      result.should eq("hello world")
    ensure
      server.close
    end
  end

  it "still works with hardcoded from_json when factory not configured" do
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

      user.name.should eq("Bob")
      user.email.should eq("bob@example.com")
    ensure
      server.close
    end
  end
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
end
