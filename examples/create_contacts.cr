# MS Graph create personal contact
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/create_contacts.cr
#
# Creates a contact in the user's personal contacts folder.
# Requires a Microsoft Graph token with Contacts.ReadWrite scope.

require "json"
require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth)

contact = {
  "givenName"      => "Pavel",
  "surname"        => "Bansky",
  "emailAddresses" => [
    {"name" => "Pavel Bansky", "address" => "pavelb@fabrikam.onmicrosoft.com"},
  ],
  "businessPhones" => ["+1 732 555 0102"],
}

def api_post(adapter, path, body : Hash)
  ri = RequestInfo.new(http_method: "POST", url_template: "{+baseurl}#{path}",
    path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})
  ri.add_header("Content-Type", "application/json")
  ri.add_header("Accept", "application/json")
  ri.body = body.to_json.to_slice
  resp = adapter.send(ri, String).receive?
  raise "Request failed for #{path}" unless resp
  JSON.parse(resp)
end

begin
  result = api_post(adapter, "/me/contacts", contact)
  puts "Created contact: #{result["displayName"]} (#{result["id"]})"
rescue ex
  STDERR.puts "Error: #{ex.message}"
  exit 1
end
