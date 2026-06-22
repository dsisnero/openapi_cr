require "./spec_helper"
require "./../src/openapi/http/auth_provider"
require "./../src/openapi/http/stdlib_adapter"

include OpenApi::Http

class TestAdapter < StdlibRequestAdapter
  def test_auth(ri)
    @auth_provider.try(&.authenticate_request(ri))
  end
end

token = ENV["MSGRAPH_TOKEN"]? || "test123"
provider = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = TestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: provider)

ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/me",
  path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})

adapter.test_auth(ri)
puts "Has Auth: #{ri.contains_header?("Authorization")}"
puts "Headers: #{ri.headers.try(&.inspect)}"
