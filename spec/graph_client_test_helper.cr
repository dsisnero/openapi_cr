require "json"
require "./src/openapi"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

# Generated pattern: ApiClient.with_pat(token).me.drive.get
adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0",
  auth_provider: BaseBearerTokenAuthenticationProvider.new(
    BearerTokenAccessTokenProvider.new(token)
  ))

base = {"baseurl" => "https://graph.microsoft.com/v1.0"}

def get(adapter, path, base)
  ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}", path_parameters: base)
  JSON.parse(adapter.send(ri, String).receive)
end

# Profile
me = get(adapter, "/me", base)
puts "=== #{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]}) ==="

# Drive
drive = get(adapter, "/me/drive", base)
puts "Drive: #{drive["driveType"]}"
if q = drive["quota"]?
  total = q["total"]?.try(&.as_i64) || 0_i64
  used = q["used"]?.try(&.as_i64) || 0_i64
  puts "Storage: #{used / 1_048_576}MB / #{total / 1_073_741_824}GB"
end

# Root files
puts "\n--- Files ---"
files = get(adapter, "/me/drive/root/children?$top=10", base)
files["value"].as_a.each do |f|
  icon = f["folder"]? ? "📁" : "📄"
  name = f["name"].to_s[0..45].ljust(46)
  puts "  #{icon} #{name}"
end

# Recent files
puts "\n--- Recent ---"
recent = get(adapter, "/me/drive/recent?$top=5", base)
recent["value"].as_a.each do |f|
  puts "  📄 #{f["name"]}"
end
