require "../spec_helper"
require "http/server"
require "../../src/serde"

include OpenApi::Http

struct SerdeUser
  include Serde::Auto
  include BackedModel

  property name : String
  property email : String

  @[Serde::Field(ignore: true)]
  @backing_store : BackingStore = BackingStoreFactory.instance.call

  def initialize(@name : String, @email : String)
    @backing_store = BackingStoreFactory.instance.call
  end

  def backing_store : BackingStore
    @backing_store
  end
end

describe "StdlibRequestAdapter with serde registry" do
  it "accepts serde_registry in constructor" do
    registry = Serde::Registry.new
    registry.register_deserializer("application/json",
      ->(bytes : Bytes) : Serde::Deserializer { Serde::JsonDeserializer.new(bytes) })
    registry.register_serializer("application/json",
      -> : Serde::Serializer { Serde::JsonSerializer.new })

    adapter = StdlibRequestAdapter.new("http://localhost", serde_registry: registry)
    adapter.serde_registry.should_not be_nil
  end

  it "deserializes JSON responses via from_json (backward compat)" do
    json = %({"name":"Alice","email":"alice@example.com"})

    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      context.response.print(json)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      registry = Serde::Registry.new
      registry.register_deserializer("application/json",
        ->(bytes : Bytes) : Serde::Deserializer { Serde::JsonDeserializer.new(bytes) })

      adapter = StdlibRequestAdapter.new("http://#{addr}", serde_registry: registry)

      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/user",
        path_parameters: {} of String => String)
      channel = adapter.send(ri, SerdeUser)
      user = channel.receive

      user.name.should eq("Alice")
      user.email.should eq("alice@example.com")
    ensure
      server.close
    end
  end

  it "deserializes a collection passed to send when a serde registry is configured" do
    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      context.response.print(%([{"name":"Alice","email":"alice@example.com"}]))
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      registry = Serde::Registry.new
      registry.register_deserializer("application/json",
        ->(bytes : Bytes) : Serde::Deserializer { Serde::JsonDeserializer.new(bytes) })
      adapter = StdlibRequestAdapter.new("http://#{addr}", serde_registry: registry)
      request = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/users",
        path_parameters: {} of String => String)

      users = adapter.send(request, Array(SerdeUser)).receive

      users.map(&.name).should eq(["Alice"])
    ensure
      server.close
    end
  end

  it "falls back to from_json when no serde registry configured" do
    json = %({"name":"Bob","email":"bob@example.com"})

    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      context.response.print(json)
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      adapter = StdlibRequestAdapter.new("http://#{addr}")

      ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/user",
        path_parameters: {} of String => String)
      channel = adapter.send(ri, SerdeUser)
      user = channel.receive

      user.name.should eq("Bob")
      user.email.should eq("bob@example.com")
    ensure
      server.close
    end
  end

  it "supports serializer retrieval for request body serialization" do
    registry = Serde::Registry.new
    registry.register_serializer("application/json",
      -> : Serde::Serializer { Serde::JsonSerializer.new })

    adapter = StdlibRequestAdapter.new("http://localhost", serde_registry: registry)

    s = adapter.serializer_for("application/json")
    s.should be_a(Serde::Serializer)
  end

  it "raises when serializer requested without registry" do
    adapter = StdlibRequestAdapter.new("http://localhost")

    expect_raises(Exception, /not configured/) do
      adapter.serializer_for("application/json")
    end
  end
end
