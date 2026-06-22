require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]? || "test123"
provider = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = StdlibRequestAdapter.new("https://httpbin.org", auth_provider: provider)

ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}/headers",
  path_parameters: {"baseurl" => "https://httpbin.org"})

ch = adapter.send(ri, String)
result = ch.receive
puts result[0..500]
