# MS Graph OneDrive using StdlibRequestAdapter  
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_example.cr

require "json"
require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth)

# Crystal-idiomatic: Channel.receive? returns nil on close (error)
def api(adapter, path)
  ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}",
    path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})
  ri.add_header("Accept", "application/json")
  body = adapter.send(ri, String).receive?
  raise "Request failed for #{path}" unless body
  JSON.parse(body)
end

me    = api(adapter, "/me")
drive = api(adapter, "/me/drive")
files = api(adapter, "/me/drive/root/children?$top=15")

puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"
puts "Drive: #{drive["driveType"]}"
files["value"].as_a.each do |f|
  icon = f["folder"]? ? "📁" : "📄"
  puts "  #{icon} #{f["name"]}"
end
