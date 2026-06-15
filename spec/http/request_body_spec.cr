require "../spec_helper"
require "http/server"

include OpenApi::Http

describe "Request body serialization" do
  it "POST sends JSON body to server" do
    received_body = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      body = context.request.body.try(&.gets_to_end) || ""
      if context.request.method == "POST"
        received_body.send(body)
        context.response.print "ok"
      end
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "POST",
        url_template: "http://#{addr}/items",
        path_parameters: {} of String => String,
      )
      ri.add_header("Content-Type", "application/json")
      ri.body = "{\"name\":\"test\"}".to_slice

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      body = received_body.receive
      body.should contain("test")
      body.should contain("name")
    ensure
      server.close
    end
  end

  it "PUT sends JSON body to server" do
    received_body = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      body = context.request.body.try(&.gets_to_end) || ""
      if context.request.method == "PUT"
        received_body.send(body)
        context.response.print "ok"
      end
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "PUT",
        url_template: "http://#{addr}/items/1",
        path_parameters: {} of String => String,
      )
      ri.add_header("Content-Type", "application/json")
      ri.body = "{\"updated\":true}".to_slice

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      body = received_body.receive
      body.should contain("updated")
      body.should contain("true")
    ensure
      server.close
    end
  end
end
