require "../spec_helper"
require "http/server"

include OpenApi::Http

describe "URL template query parameter expansion" do
  it "resolves {?q} into ?q=value on outgoing request" do
    received_path = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      q = context.request.query
      received_path.send(context.request.resource)
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "GET",
        url_template: "http://#{addr}/items{?q}",
        path_parameters: {"baseurl" => "http://#{addr}"},
        query_parameters: {"q" => "search"},
      )

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      path = received_path.receive
      path.should contain("/items?q=search")
    ensure
      server.close
    end
  end

  it "resolves {?direction,sort} with multiple params" do
    received_path = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      q = context.request.query
      received_path.send(context.request.resource)
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "GET",
        url_template: "http://#{addr}/repos{?direction,sort}",
        path_parameters: {"baseurl" => "http://#{addr}"},
        query_parameters: {"direction" => "asc", "sort" => "name"},
      )

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      path = received_path.receive
      path.should contain("/repos?direction=asc&sort=name")
    ensure
      server.close
    end
  end

  it "resolves encoded OData template names using their decoded wire names" do
    received_path = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      received_path.send(context.request.resource)
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "GET",
        url_template: "http://#{addr}/messages{?%24top}",
        path_parameters: {"baseurl" => "http://#{addr}"},
        query_parameters: {"$top" => "50"},
      )

      StdlibRequestAdapter.new("http://#{addr}").send_no_content(ri).receive

      received_path.receive.should contain("%24top=50")
    ensure
      server.close
    end
  end

  it "omits undefined query params" do
    received_path = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      q = context.request.query
      received_path.send(context.request.resource)
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "GET",
        url_template: "http://#{addr}/items{?q,sort}",
        path_parameters: {"baseurl" => "http://#{addr}"},
        query_parameters: {"q" => "search"},
      )

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      path = received_path.receive
      path.should contain("/items?q=search")
    ensure
      server.close
    end
  end

  it "RequestConfiguration.query_parameters flow to outgoing request" do
    received_path = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      q = context.request.query
      received_path.send(context.request.resource)
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      ri = RequestInfo.new(
        http_method: "GET",
        url_template: "http://#{addr}/repos{?type,direction}",
        path_parameters: {"baseurl" => "http://#{addr}"},
        query_parameters: {"type" => "private", "direction" => "asc"},
      )

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      path = received_path.receive
      path.should contain("/repos?")
      path.should contain("type=private")
      path.should contain("direction=asc")
    ensure
      server.close
    end
  end
end
