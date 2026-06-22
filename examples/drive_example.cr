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

def get(adapter, path)
  ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}",
    path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})
  ri.add_header("Accept", "application/json")
  adapter.send(ri, String).receive
end

me    = JSON.parse(get(adapter, "/me"))
drive = JSON.parse(get(adapter, "/me/drive"))
files = JSON.parse(get(adapter, "/me/drive/root/children?$top=15"))

puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"
puts "Drive: #{drive["driveType"]}"
files["value"].as_a.each do |f|
  icon = f["folder"]? ? "📁" : "📄"
  puts "  #{icon} #{f["name"]}"
end
