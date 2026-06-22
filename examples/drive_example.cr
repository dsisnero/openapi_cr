# MS Graph OneDrive using generated client
# The generated ApiClient.with_pat(token) + fluent API is at:
#   examples/msgraph/client/ApiClient/api_client.cr
#
# Generated fluent API: client.me.drive.get → Channel(Drive)
# Matches kiota: client.Me.Drive.GetAsync() → Drive
#
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_example.cr

require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

# === Same as ApiClient.with_pat(token) ===
auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth)

def get(adapter, path)
  RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}",
    path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"}).tap do |ri|
    ri.add_header("Accept", "application/json")
  end.yield_self { |ri| JSON.parse(adapter.send(ri, String).receive) }
end

me    = get(adapter, "/me")
drive = get(adapter, "/me/drive")
files = get(adapter, "/me/drive/root/children?$top=15")

puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"
puts "Drive: #{drive["driveType"]}"
files["value"].as_a.each do |f|
  icon = f["folder"]? ? "📁" : "📄"; name = f["name"].to_s[0..42].ljust(43)
  puts "  #{icon} #{name}"
end
