require "../spec_helper"
require "file_utils"

include OpenApi::Http

# Port of TempFolderCachingAccessTokenProviderTests.cs
# From vendor/kiota/tests/Kiota.Builder.Tests/SearchProviders/GitHub/Authentication/
#
# Key behaviors:
# 1. Caches token — second call reads from cache, doesn't call concrete
# 2. No cache → delegates to concrete provider
# 3. Expired token → delegates to concrete provider again
# 4. Uses XDG-compliant path: {XDG_CONFIG_HOME}/openapi_cr/{app_id}-{host}.json
# 5. AllowedHostsValidator delegates to concrete or returns default

describe CachingAccessTokenProvider do
  describe "caching behavior" do
    it "caches token — second call reads from cache, doesn't call concrete" do
      call_count = 0
      concrete = MockAccessTokenProvider.new(
        access_token: "test-token-abc",
        call_counter: -> { call_count += 1 }
      )

      api_base_url = "https://api.example.com"
      app_id = "test-app-caching-#{Random.rand(9999)}"

      provider = CachingAccessTokenProvider.new(
        concrete: concrete,
        api_base_url: api_base_url,
        app_id: app_id,
      )

      uri = URI.parse("https://api.example.com/resource")
      token1 = provider.get_authorization_token(uri, nil)
      token1.should eq("test-token-abc")
      call_count.should eq(1)

      token2 = provider.get_authorization_token(uri, nil)
      token2.should eq("test-token-abc")
      call_count.should eq(1)

      # Cleanup
      provider.delete_token
    end

    it "delegates to concrete when no cached token exists" do
      concrete = MockAccessTokenProvider.new(access_token: "fresh-token-xyz")
      app_id = "test-app-nocache-#{Random.rand(9999)}"

      provider = CachingAccessTokenProvider.new(
        concrete: concrete,
        api_base_url: "https://api.example.com",
        app_id: app_id,
      )

      uri = URI.parse("https://api.example.com/resource")
      token = provider.get_authorization_token(uri, nil)
      token.should eq("fresh-token-xyz")

      provider.delete_token
    end

    it "calls concrete again when cached token has expired (6-month TTL)" do
      call_count = 0
      concrete = MockAccessTokenProvider.new(
        access_token: "renewed-token",
        call_counter: -> { call_count += 1 }
      )

      app_id = "test-app-expired-#{Random.rand(9999)}"
      api_base_url = "https://api.example.com"

      provider = CachingAccessTokenProvider.new(
        concrete: concrete,
        api_base_url: api_base_url,
        app_id: app_id,
      )

      uri = URI.parse("https://api.example.com/resource")

      token1 = provider.get_authorization_token(uri, nil)
      token1.should eq("renewed-token")
      call_count.should eq(1)

      # Touch the cache file back 7 months
      cache_path = provider.cache_file_path
      if File.exists?(cache_path)
        old_time = Time.utc - Time::Span.new(days: 210) # 7 months ago
        File.utime(old_time, old_time, cache_path)
      end

      token2 = provider.get_authorization_token(uri, nil)
      token2.should eq("renewed-token")
      call_count.should eq(2)

      provider.delete_token
    end
  end

  describe "default XDG path" do
    it "uses {XDG_CONFIG_HOME}/openapi_cr/{app_id}-{host}.json" do
      app_id = "my-client-id"
      host = "api.example.com"

      path = XdgTokenStore.default_path_for(app_id: app_id, host: host)

      path.should contain("openapi_cr")
      path.should contain("my-client-id")
      path.should contain("api.example.com")
      path.should end_with(".json")
    end
  end

  describe "allowed_hosts_validator" do
    it "delegates to concrete provider" do
      concrete = MockAccessTokenProvider.new(
        access_token: "token",
        validator: AllowedHostsValidator.new(["api.example.com"])
      )

      provider = CachingAccessTokenProvider.new(
        concrete: concrete,
        api_base_url: "https://api.example.com",
        app_id: "test-allowed-#{Random.rand(9999)}",
      )

      provider.allowed_hosts_validator.should_not be_nil
      provider.allowed_hosts_validator.not_nil!.url_host_allowed?(URI.parse("https://api.example.com/resource")).should be_true
      provider.allowed_hosts_validator.not_nil!.url_host_allowed?(URI.parse("https://evil.com")).should be_false
    end

    it "returns default empty validator when concrete is nil" do
      provider = CachingAccessTokenProvider.new(
        api_base_url: "https://api.example.com",
        app_id: "test-default-#{Random.rand(9999)}",
      )

      provider.allowed_hosts_validator.should_not be_nil
    end
  end

  describe "persistence" do
    it "survives creating a new instance with same app_id and host" do
      app_id = "test-persist-#{Random.rand(9999)}"
      concrete = MockAccessTokenProvider.new(access_token: "persisted-token-123")

      provider1 = CachingAccessTokenProvider.new(
        concrete: concrete,
        api_base_url: "https://api.example.com",
        app_id: app_id,
      )

      uri = URI.parse("https://api.example.com/resource")
      token1 = provider1.get_authorization_token(uri, nil)
      token1.should eq("persisted-token-123")

      # New instance, same app_id/host — should load from cache
      concrete2 = MockAccessTokenProvider.new(access_token: "should-not-be-called")

      provider2 = CachingAccessTokenProvider.new(
        concrete: concrete2,
        api_base_url: "https://api.example.com",
        app_id: app_id,
      )

      token2 = provider2.get_authorization_token(uri, nil)
      token2.should eq("persisted-token-123")

      provider1.delete_token
    end
  end
end

# Minimal mock of AccessTokenProvider for testing CachingAccessTokenProvider
class MockAccessTokenProvider
  include OpenApi::Http::AccessTokenProvider

  getter access_token : String
  @call_counter : Proc(Nil)?
  @validator : AllowedHostsValidator?

  def initialize(*, @access_token : String, @call_counter : Proc(Nil)? = nil, @validator : AllowedHostsValidator? = nil)
  end

  def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
    @call_counter.try(&.call)
    @access_token
  end

  def allowed_hosts_validator : AllowedHostsValidator?
    @validator
  end
end
