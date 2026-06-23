require "../spec_helper"
require "http/server"

include OpenApi

describe Http::OAuth2AccessTokenProvider do
  describe "authorization code flow" do
    it "starts callback server and exchanges code for token" do
      token_hits = 0
      token_server = HTTP::Server.new do |ctx|
        token_hits += 1
        body = ctx.request.body.try(&.gets_to_end)
        if body && body.includes?("code=test_auth_code")
          ctx.response.content_type = "application/json"
          ctx.response.print %({"access_token":"at-abc","token_type":"Bearer","expires_in":3600,"refresh_token":"rt-xyz"})
        else
          ctx.response.status_code = 400
        end
      end
      token_addr = token_server.bind_unused_port
      spawn { token_server.listen }

      provider = Http::OAuth2AccessTokenProvider.new(
        token_url: "http://127.0.0.1:#{token_addr.port}/token",
        client_id: "test-client",
        client_secret: "test-secret",
        authorization_url: "http://127.0.0.1:#{token_addr.port}/authorize",
        redirect_port: 0,
      )

      # Start token acquisition (starts callback server, blocks waiting for code)
      result = Channel(String?).new(1)
      spawn do
        result.send(provider.get_authorization_token(URI.parse("https://example.com"), nil))
      end

      sleep 0.2
      port = provider.redirect_port
      port.should be > 0

      # Simulate OAuth redirect hitting callback
      HTTP::Client.get("http://127.0.0.1:#{port}/?code=test_auth_code")

      token = result.receive
      token.should eq("at-abc")
      token_hits.should eq(1)
    ensure
      token_server.try(&.close)
      provider.try(&.close)
    end
  end
end
