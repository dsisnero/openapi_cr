require "../spec_helper"
require "http/server"

include OpenApi::Http

describe "Authentication integration" do
  it "adds Authorization header via BearerToken auth" do
    received_auth = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      received_auth.send(context.request.headers["Authorization"]? || "none")
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    auth = BearerTokenAccessTokenProvider.new("test-token-123")
    provider = BaseBearerTokenAuthenticationProvider.new(auth)
    adapter = StdlibRequestAdapter.new("http://#{addr}", auth_provider: provider)

    ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/test",
      path_parameters: {} of String => String)
    adapter.send_no_content(ri).receive

    auth_header = received_auth.receive
    auth_header.should eq("Bearer test-token-123")
    server.close
  end

  it "does not add auth header with anonymous provider" do
    received_auth = Channel(String).new(1)

    server = HTTP::Server.new do |context|
      received_auth.send(context.request.headers["Authorization"]? || "none")
      context.response.print "ok"
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    adapter = StdlibRequestAdapter.new("http://#{addr}")
    ri = RequestInfo.new(http_method: "GET", url_template: "http://#{addr}/test",
      path_parameters: {} of String => String)
    adapter.send_no_content(ri).receive

    auth_header = received_auth.receive
    auth_header.should eq("none")
    server.close
  end
end
