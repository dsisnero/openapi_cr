require "../spec_helper"
require "http/server"

include OpenApi

private class CountingAuth
  include Http::AuthenticationProvider

  def authenticate_request(request_info : Http::RequestInfo?, additional_auth_context : Hash(String, String) = {} of String => String)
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

      adapter = Http::StdlibRequestAdapter.new(
        base_url: "http://127.0.0.1:#{addr.port}",
        auth_provider: CountingAuth.new,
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
end
