require "../spec_helper"
require "http/server"

include OpenApi::Http

describe "StdlibRequestAdapter path parameter resolution" do
  it "does NOT resolve placeholder when path_parameters key mismatches percent-encoded name" do
    # RED: current codegen uses "contact_id" key but URL template has {contact%2Did}
    # This test proves the mismatch causes unresOLved placeholders in the URL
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
        url_template: "http://#{addr}/me/contacts/{contact%2Did}",
        path_parameters: {"baseurl" => "http://#{addr}", "contact_id" => "abc123"},
      )

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      path = received_path.receive
      # BUG: {contact%2Did} is NOT replaced because key "contact_id" != "contact%2Did"
      path.should contain("{contact%2Did}")
    ensure
      server.close
    end
  end

  it "resolves percent-encoded placeholder {contact%2Did} with matching path_parameters key" do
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
        url_template: "http://#{addr}/me/contacts/{contact%2Did}",
        path_parameters: {"baseurl" => "http://#{addr}", "contact%2Did" => "abc123"},
      )

      adapter = StdlibRequestAdapter.new("http://#{addr}")
      channel = adapter.send_no_content(ri)
      channel.receive

      path = received_path.receive
      path.should contain("/me/contacts/abc123")
    ensure
      server.close
    end
  end
end
