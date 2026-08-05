require "../spec_helper"
require "http/server"

include OpenApi

private class CountingAuth
  include Http::AuthenticationProvider

  getter calls = 0

  def authenticate_request(request_info : Http::RequestInfo?, additional_auth_context : Hash(String, String) = {} of String => String)
    @calls += 1
  end
end

private class RecordingTelemetry
  include Http::RequestTelemetry

  getter events = [] of String

  def request_started(method : String, url : String)
    @events << "start #{method} #{url}"
  end

  def response_received(status_code : Int32, body_size : Int32)
    @events << "response #{status_code} #{body_size}"
  end

  def request_failed(error : Exception)
    @events << "failed #{error.class.name}"
  end
end

describe Http::StdlibRequestAdapter do
  describe "retry" do
    it "retries on 429 with Retry-After header" do
      retry_count = 0
      server = HTTP::Server.new do |ctx|
        retry_count += 1
        if retry_count < 3
          ctx.response.status_code = 429
          ctx.response.headers["Retry-After"] = "0"
        else
          ctx.response.status_code = 200
          ctx.response.print %({"ok":true})
        end
      end
      addr = server.bind_unused_port
      spawn { server.listen }

      auth = CountingAuth.new
      adapter = Http::StdlibRequestAdapter.new(
        base_url: "http://127.0.0.1:#{addr.port}",
        auth_provider: auth,
        max_retries: 5,
      )
      ri = Http::RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/")
      chan = adapter.send(ri, JSON::Any)
      val = chan.receive?

      val.should_not be_nil
      retry_count.should eq(3)
    ensure
      server.try(&.close)
    end
  end

  describe "redirect" do
    it "follows a relative Location header without reauthenticating" do
      requests = [] of String
      server = HTTP::Server.new do |ctx|
        requests << ctx.request.path
        case ctx.request.path
        when "/start"
          ctx.response.status_code = 302
          ctx.response.headers["Location"] = "/complete"
        when "/complete"
          ctx.response.status_code = 200
          ctx.response.print %({"ok":true})
        end
      end
      addr = server.bind_unused_port
      spawn { server.listen }

      auth = CountingAuth.new
      adapter = Http::StdlibRequestAdapter.new(
        base_url: "http://127.0.0.1:#{addr.port}",
        auth_provider: auth,
      )
      ri = Http::RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/start")

      adapter.send(ri, JSON::Any).receive?.should_not be_nil
      requests.should eq(["/start", "/complete"])
      auth.calls.should eq(1)
    ensure
      server.try(&.close)
    end

    it "stops after the configured maximum redirects" do
      server = HTTP::Server.new do |ctx|
        ctx.response.status_code = 302
        ctx.response.headers["Location"] = "/again"
      end
      addr = server.bind_unused_port
      spawn { server.listen }

      adapter = Http::StdlibRequestAdapter.new(
        base_url: "http://127.0.0.1:#{addr.port}",
        auth_provider: CountingAuth.new,
        max_redirects: 1,
      )
      ri = Http::RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/again")

      adapter.send(ri, JSON::Any).receive?.should be_nil
    ensure
      server.try(&.close)
    end
  end

  describe "telemetry" do
    it "reports the request and the terminal response" do
      server = HTTP::Server.new do |ctx|
        ctx.response.status_code = 200
        ctx.response.print %({"ok":true})
      end
      addr = server.bind_unused_port
      spawn { server.listen }
      telemetry = RecordingTelemetry.new

      adapter = Http::StdlibRequestAdapter.new(
        base_url: "http://127.0.0.1:#{addr.port}",
        auth_provider: CountingAuth.new,
        telemetry: telemetry,
      )
      ri = Http::RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/telemetry")

      adapter.send(ri, JSON::Any).receive?.should_not be_nil
      telemetry.events.should eq([
        "start GET http://127.0.0.1:#{addr.port}/telemetry",
        "response 200 11",
      ])
    ensure
      server.try(&.close)
    end
  end
end
