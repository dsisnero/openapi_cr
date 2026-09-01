require "../spec_helper"

include OpenApi::Http

describe OAuth2AccessTokenProvider do
  it "implements AccessTokenProvider" do
    provider = OAuth2AccessTokenProvider.new(
      token_url: "https://example.com/token",
      client_id: "id",
      client_secret: "secret"
    )
    provider.should be_a(AccessTokenProvider)
  end

  it "has allowed_hosts_validator" do
    provider = OAuth2AccessTokenProvider.new(
      token_url: "https://example.com/token",
      client_id: "id",
      client_secret: "secret",
      allowed_hosts: ["api.example.com"]
    )
    provider.allowed_hosts_validator.should_not be_nil
  end

  it "stores credentials" do
    provider = OAuth2AccessTokenProvider.new(
      token_url: "https://example.com/token",
      client_id: "my-client",
      client_secret: "my-secret"
    )
    provider.client_id.should eq("my-client")
  end

  it "returns empty token when no token fetched" do
    provider = OAuth2AccessTokenProvider.new(
      token_url: "https://example.com/token",
      client_id: "id",
      client_secret: "secret"
    )
    uri = URI.parse("https://api.example.com/resource")
    provider.get_authorization_token(uri, nil).should be_nil
  end
end

describe TokenStore do
  it "persists and loads tokens from file" do
    path = "/tmp/test_token_store_#{Random.rand(9999)}.json"
    store = TokenStore.new(path)

    token = OAuth2Token.new(
      access_token: "test-token-abc",
      token_type: "Bearer",
      expires_in: 3600,
      scope: "read"
    )
    store.save(token)

    loaded = store.load
    loaded.should_not be_nil
    if lt = loaded
      lt.access_token.should eq("test-token-abc")
      lt.token_type.should eq("Bearer")
      lt.scope.should eq("read")
      lt.expired?.should be_false
    end
  end

  it "returns nil when no saved token exists" do
    path = "/tmp/test_token_store_empty_#{Random.rand(9999)}.json"
    store = TokenStore.new(path)
    store.load.should be_nil
  end

  it "preserves the token save time so expired cached tokens refresh" do
    path = "/tmp/test_token_store_expired_#{Random.rand(9999)}.json"
    store = TokenStore.new(path)
    token = OAuth2Token.new(access_token: "expired", expires_in: 1)
    token.saved_at = Time.utc - 2.seconds

    store.save(token)

    store.load.not_nil!.expired?.should be_true
  ensure
    path.try { |value| File.delete(value) if File.exists?(value) }
  end
end

describe "OAuth2 client credentials flow" do
  it "fetches token from mock token server" do
    server = HTTP::Server.new do |context|
      if context.request.method == "POST" && context.request.resource == "/token"
        context.response.content_type = "application/json"
        context.response.print %({
          "access_token": "mock-access-token-xyz",
          "token_type": "Bearer",
          "expires_in": 3600,
          "scope": "read"
        })
      else
        context.response.status = HTTP::Status::NOT_FOUND
      end
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      provider = OAuth2AccessTokenProvider.new(
        token_url: "http://#{addr}/token",
        client_id: "test-client",
        client_secret: "test-secret",
        scope: "read"
      )

      token = provider.get_authorization_token(URI.parse("http://#{addr}/api"), nil)
      token.should eq("mock-access-token-xyz")
    ensure
      server.close
    end
  end
end

describe "OAuth2 device code flow" do
  it "accepts device_authorization_url parameter" do
    provider = OAuth2AccessTokenProvider.new(
      token_url: "https://example.com/token",
      client_id: "id",
      client_secret: "secret",
      device_authorization_url: "https://example.com/device"
    )
    provider.should be_a(AccessTokenProvider)
  end
end
