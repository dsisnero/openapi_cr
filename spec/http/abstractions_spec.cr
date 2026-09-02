require "../spec_helper"

include OpenApi::Http

# Concrete implementations for module inclusion tests
private class StubAccessTokenProvider
  include OpenApi::Http::AccessTokenProvider

  def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
    nil
  end

  def allowed_hosts_validator : OpenApi::Http::AllowedHostsValidator?
    nil
  end
end

private class StubBackedModel
  include OpenApi::Http::BackedModel

  def backing_store : OpenApi::Http::BackingStore
    OpenApi::Http::InMemoryBackingStore.new
  end
end

private class MockAccessTokenProvider
  include OpenApi::Http::AccessTokenProvider

  getter token : String?
  getter validator : OpenApi::Http::AllowedHostsValidator?

  def initialize(@token : String? = nil, @validator : OpenApi::Http::AllowedHostsValidator? = nil)
  end

  def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
    @token
  end

  def allowed_hosts_validator : OpenApi::Http::AllowedHostsValidator?
    @validator
  end
end

private struct TypedQueryParameters
  include OpenApi::Http::RequestQueryParameters

  def to_query_parameters : Hash(String, String)
    {"page" => "2"}
  end
end

describe RequestConfiguration do
  it "accepts typed generated query parameters while preserving hash input" do
    configuration = RequestConfiguration.new
    configuration.query_parameters = TypedQueryParameters.new
    configuration.query_parameters_hash.should eq({"page" => "2"})

    configuration.query_parameters = {"per_page" => "100"}
    configuration.query_parameters_hash.should eq({"per_page" => "100"})
  end
end

describe ApiError do
  describe "#initialize" do
    it "creates with message and status code" do
      error = ApiError.new("Not found", 404)
      error.message.should eq("Not found")
      error.status_code.should eq(404)
    end
  end

  describe "#status_code" do
    it "can be set and read" do
      error = ApiError.new("Bad request")
      error.status_code = 400
      error.status_code.should eq(400)
    end
  end

  describe "#response_headers" do
    it "defaults to nil" do
      error = ApiError.new("Error")
      error.response_headers.should be_nil
    end

    it "can be set" do
      error = ApiError.new("Error")
      headers = HTTP::Headers.new
      headers["Content-Type"] = "application/json"
      error.response_headers = headers
      error.response_headers.should_not be_nil
    end
  end
end

describe InMemoryBackingStore do
  describe "#initialization_completed?" do
    it "defaults to true" do
      store = InMemoryBackingStore.new
      store.initialization_completed?.should be_true
    end

    it "can be changed" do
      store = InMemoryBackingStore.new
      store.initialization_completed = false
      store.initialization_completed?.should be_false
    end
  end

  describe "#get" do
    it "returns nil for empty key" do
      store = InMemoryBackingStore.new
      store.get("").should be_nil
    end

    it "returns nil for whitespace-only key" do
      store = InMemoryBackingStore.new
      store.get("   ").should be_nil
    end

    it "returns nil for unchanged value when return_only_changed_values is true" do
      store = InMemoryBackingStore.new
      store.initialization_completed = false
      store.set("name", "Alice")
      store.initialization_completed = true
      store.return_only_changed_values = true
      store.get("name").should be_nil
    end
  end

  describe "#set" do
    it "stores and retrieves values" do
      store = InMemoryBackingStore.new
      store.set("name", "Alice")
      val = store.get("name")
      val.should_not be_nil
      val.not_nil!.as_s.should eq("Alice")
    end

    it "ignores empty key" do
      store = InMemoryBackingStore.new
      store.set("", "value")
      store.enumerate_keys.should be_empty
    end

    it "ignores whitespace-only key" do
      store = InMemoryBackingStore.new
      store.set("  ", "value")
      store.enumerate_keys.should be_empty
    end
  end

  describe "#changed_values" do
    it "tracks changed values" do
      store = InMemoryBackingStore.new
      store.set("name", "Bob")
      store.changed_values.has_key?("name").should be_true
    end

    it "does not track changes before initialization_completed" do
      store = InMemoryBackingStore.new
      store.initialization_completed = false
      store.set("name", "Alice")
      store.changed_values.has_key?("name").should be_false
    end
  end

  describe "#enumerate_keys" do
    it "returns all stored keys" do
      store = InMemoryBackingStore.new
      store.set("a", 1)
      store.set("b", 2)
      keys = store.enumerate_keys.sort
      keys.should eq(["a", "b"])
    end
  end

  describe "#clear" do
    it "clears all values" do
      store = InMemoryBackingStore.new
      store.set("x", 1)
      store.clear
      store.enumerate_keys.should be_empty
    end
  end

  describe "#return_only_changed_values?" do
    it "defaults to false" do
      store = InMemoryBackingStore.new
      store.return_only_changed_values?.should be_false
    end

    it "can be set to true" do
      store = InMemoryBackingStore.new
      store.return_only_changed_values = true
      store.return_only_changed_values?.should be_true
    end
  end

  describe "#subscribe" do
    it "returns a non-empty subscription id" do
      store = InMemoryBackingStore.new
      id = store.subscribe(->(_key : String, _old_val : JSON::Any, _new_val : JSON::Any) { })
      id.should_not be_empty
    end

    it "calls subscriber on set" do
      store = InMemoryBackingStore.new
      called_key = ""
      called_old : JSON::Any? = nil
      called_new : JSON::Any? = nil
      store.subscribe(->(key : String, old_val : JSON::Any, new_val : JSON::Any) do
        called_key = key
        called_old = old_val
        called_new = new_val
      end)
      store.set("name", "Alice")
      called_key.should eq("name")
      called_new.not_nil!.as_s.should eq("Alice")
    end
  end

  describe "#unsubscribe" do
    it "stops callbacks after unsubscribe" do
      store = InMemoryBackingStore.new
      calls = 0
      id = store.subscribe(->(_key : String, _old_val : JSON::Any, _new_val : JSON::Any) { calls += 1 })
      store.set("a", "1")
      calls.should eq(1)
      store.unsubscribe(id)
      store.set("b", "2")
      calls.should eq(1)
    end
  end

  describe "#subscribe_with_id" do
    it "accepts a custom subscription id" do
      store = InMemoryBackingStore.new
      store.subscribe_with_id("my-id", ->(_key : String, _old_val : JSON::Any, _new_val : JSON::Any) { })
    end

    it "rejects empty subscription id" do
      store = InMemoryBackingStore.new
      expect_raises(ArgumentError) do
        store.subscribe_with_id("", ->(_key : String, _old_val : JSON::Any, _new_val : JSON::Any) { })
      end
    end
  end

  describe "#enumerate_keys_for_values_changed_to_nil" do
    it "returns keys of values set to nil" do
      store = InMemoryBackingStore.new
      store.set("name", "Alice")
      store.set("phone", nil)
      store.enumerate_keys_for_values_changed_to_nil.should contain("phone")
    end
  end
end

describe AllowedHostsValidator do
  describe "#initialize" do
    it "creates with allowed hosts" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.allowed_hosts.should contain("api.example.com")
    end
  end

  describe "#url_host_allowed?" do
    it "returns true for allowed host" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.url_host_allowed?(URI.parse("https://api.example.com/v1/users")).should be_true
    end

    it "returns false for disallowed host" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.url_host_allowed?(URI.parse("https://evil.com")).should be_false
    end

    it "returns true when no hosts configured (allow all)" do
      validator = AllowedHostsValidator.new([] of String)
      validator.url_host_allowed?(URI.parse("https://anything.com")).should be_true
    end

    it "returns false for nil uri" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.url_host_allowed?(nil).should be_false
    end

    it "matches case-insensitively" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.url_host_allowed?(URI.parse("https://API.EXAMPLE.COM/v1")).should be_true
    end

    it "uses hostname not host for port stripping" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.url_host_allowed?(URI.parse("https://api.example.com:8080/v1")).should be_true
    end
  end

  describe "#set_allowed_hosts" do
    it "sets new allowed hosts" do
      validator = AllowedHostsValidator.new(["api.example.com"])
      validator.set_allowed_hosts(["graph.microsoft.com"])
      validator.url_host_allowed?(URI.parse("https://api.example.com")).should be_false
      validator.url_host_allowed?(URI.parse("https://graph.microsoft.com/v1/me")).should be_true
    end

    it "rejects hosts with http prefix" do
      validator = AllowedHostsValidator.new
      expect_raises(ArgumentError) do
        validator.set_allowed_hosts_error_check(["http://graph.microsoft.com"])
      end
    end

    it "rejects hosts with https prefix" do
      validator = AllowedHostsValidator.new
      expect_raises(ArgumentError) do
        validator.set_allowed_hosts_error_check(["https://graph.microsoft.com"])
      end
    end

    it "accepts valid hosts with error check" do
      validator = AllowedHostsValidator.new
      validator.set_allowed_hosts_error_check(["graph.microsoft.com"])
      validator.url_host_allowed?(URI.parse("https://graph.microsoft.com/v1.0/me")).should be_true
    end
  end
end

describe KeyLocation do
  it "has QueryParameter member" do
    KeyLocation::QueryParameter.should be_a(KeyLocation)
  end

  it "has Header member" do
    KeyLocation::Header.should be_a(KeyLocation)
  end

  it "has distinct values" do
    KeyLocation::QueryParameter.should_not eq(KeyLocation::Header)
  end
end

describe ApiErrorable do
  it "ApiError includes ApiErrorable" do
    ApiError.new("test").is_a?(ApiErrorable).should be_true
  end
end

describe AccessTokenProvider do
  it "is a module that can be included" do
    StubAccessTokenProvider.new.should be_a(OpenApi::Http::AccessTokenProvider)
  end
end

describe BackingStoreFactory do
  it "has a factory instance" do
    BackingStoreFactory.instance.should_not be_nil
  end

  it "factory instance creates a BackingStore" do
    store = BackingStoreFactory.instance.call
    store.should_not be_nil
    store.should be_a(BackingStore)
  end
end

describe BackedModel do
  it "is a module that can be included" do
    StubBackedModel.new.should be_a(OpenApi::Http::BackedModel)
  end
end

describe ApiKeyAuthenticationProvider do
  describe ".new" do
    it "creates provider with header key location" do
      provider = ApiKeyAuthenticationProvider.new("key", "param", KeyLocation::Header)
      provider.should be_a(AuthenticationProvider)
    end

    it "creates provider with query parameter key location" do
      provider = ApiKeyAuthenticationProvider.new("key", "param", KeyLocation::QueryParameter)
      provider.should be_a(AuthenticationProvider)
    end

    it "rejects empty api key" do
      expect_raises(ArgumentError, "api_key cannot be empty") do
        ApiKeyAuthenticationProvider.new("", "param", KeyLocation::Header)
      end
    end

    it "rejects empty parameter name" do
      expect_raises(ArgumentError, "parameter_name cannot be empty") do
        ApiKeyAuthenticationProvider.new("key", "", KeyLocation::Header)
      end
    end

    it "rejects nil request" do
      provider = ApiKeyAuthenticationProvider.new("key", "param", KeyLocation::Header)
      expect_raises(ArgumentError, "request cannot be nil") do
        provider.authenticate_request(nil)
      end
    end
  end

  describe "#authenticate_request with header key location" do
    it "adds key to headers" do
      provider = ApiKeyAuthenticationProvider.new("key", "param", KeyLocation::Header)
      request = RequestInfo.new(url_template: "https://localhost")
      provider.authenticate_request(request)

      uri = request.get_uri
      uri.should_not be_nil
      uri.try(&.to_s).should eq("https://localhost")
      request.contains_header?("param").should be_true
      request.headers.try(&.["param"]).should eq("key")
    end
  end

  describe "#authenticate_request with query parameter key location" do
    it "adds key to query parameters" do
      provider = ApiKeyAuthenticationProvider.new("key", "param", KeyLocation::QueryParameter)
      request = RequestInfo.new(url_template: "https://localhost")
      provider.authenticate_request(request)

      uri = request.get_uri
      uri.should_not be_nil
      uri.try(&.query_params["param"]).should eq("key")
    end
  end
end

describe BaseBearerTokenAuthenticationProvider do
  describe ".new" do
    it "creates with access token provider" do
      mock = MockAccessTokenProvider.new
      provider = BaseBearerTokenAuthenticationProvider.new(mock)
      provider.should be_a(AuthenticationProvider)
    end

    it "implements AuthenticationProvider interface" do
      mock = MockAccessTokenProvider.new
      provider = BaseBearerTokenAuthenticationProvider.new(mock)
      provider.is_a?(AuthenticationProvider).should be_true
    end
  end

  describe "#authenticate_request" do
    it "adds bearer token to headers" do
      mock = MockAccessTokenProvider.new(token: "test-token")
      provider = BaseBearerTokenAuthenticationProvider.new(mock)
      request = RequestInfo.new(url_template: "https://example.com")
      provider.authenticate_request(request)

      request.contains_header?("Authorization").should be_true
      request.headers.try(&.["Authorization"]).should eq("Bearer test-token")
    end

    it "does not overwrite existing Authorization header" do
      mock = MockAccessTokenProvider.new(token: "test-token")
      provider = BaseBearerTokenAuthenticationProvider.new(mock)
      request = RequestInfo.new(url_template: "https://example.com")
      request.add_header("Authorization", "Bearer existing-token")
      provider.authenticate_request(request)

      request.headers.try(&.["Authorization"]).should eq("Bearer existing-token")
    end

    it "replaces Authorization header when claims present in auth context" do
      mock = MockAccessTokenProvider.new(token: "new-token")
      provider = BaseBearerTokenAuthenticationProvider.new(mock)
      request = RequestInfo.new(url_template: "https://example.com")
      request.add_header("Authorization", "Bearer old-token")
      provider.authenticate_request(request, {"claims" => "some-claim"})

      request.headers.try(&.["Authorization"]).should eq("Bearer new-token")
    end

    it "rejects nil request" do
      mock = MockAccessTokenProvider.new
      provider = BaseBearerTokenAuthenticationProvider.new(mock)
      expect_raises(ArgumentError, "request cannot be nil") do
        provider.authenticate_request(nil)
      end
    end
  end
end

describe BearerTokenAccessTokenProvider do
  it "implements AccessTokenProvider" do
    provider = BearerTokenAccessTokenProvider.new("my-token")
    provider.should be_a(AccessTokenProvider)
  end

  it "returns the token" do
    provider = BearerTokenAccessTokenProvider.new("my-token")
    provider.get_authorization_token(URI.parse("https://example.com"), nil).should eq("my-token")
  end

  it "has no host validator" do
    provider = BearerTokenAccessTokenProvider.new("my-token")
    provider.allowed_hosts_validator.should be_nil
  end
end

describe EnvAccessTokenProvider do
  it "returns token from environment variable" do
    ENV["TEST_TOKEN"] = "env-token-abc"
    provider = EnvAccessTokenProvider.new("TEST_TOKEN")
    provider.get_authorization_token(URI.parse("https://example.com"), nil).should eq("env-token-abc")
    ENV.delete("TEST_TOKEN")
  end

  it "returns nil when env var is not set" do
    ENV.delete("NONEXISTENT_TOKEN")
    provider = EnvAccessTokenProvider.new("NONEXISTENT_TOKEN")
    provider.get_authorization_token(URI.parse("https://example.com"), nil).should be_nil
  end

  it "uses MS_GRAPH_TOKEN by default" do
    prov = EnvAccessTokenProvider.new
    prov.should be_a(AccessTokenProvider)
  end
end
