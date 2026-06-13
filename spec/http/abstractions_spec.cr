require "../spec_helper"

include Openapi::Http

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
  describe "#get / #set" do
    it "stores and retrieves values" do
      store = InMemoryBackingStore.new
      store.set("name", "Alice")
      val = store.get("name")
      val.should_not be_nil
      val.not_nil!.as_s.should eq("Alice")
    end

    it "returns nil for missing keys" do
      store = InMemoryBackingStore.new
      store.get("missing").should be_nil
    end
  end

  describe "#changed_values" do
    it "tracks changed values" do
      store = InMemoryBackingStore.new
      store.set("name", "Bob")
      store.changed_values.has_key?("name").should be_true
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
  end
end
