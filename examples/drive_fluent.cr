# MS Graph OneDrive — fluent API client
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_fluent.cr

require "json"
require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

struct FluentClient
  def initialize(@token : String)
    auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(@token))
    @adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth)
  end

  def get(path : String) : JSON::Any
    ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}",
      path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})
    ri.add_header("Accept", "application/json")
    body = @adapter.send(ri, String).receive?
    raise "Request failed for #{path}" unless body
    JSON.parse(body)
  end
end

client = FluentClient.new(token)

me    = client.get("/me")
drive = client.get("/me/drive")
files = client.get("/me/drive/root/children?$top=15&$orderby=name")

puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"
puts "Drive: #{drive["driveType"]}"

files["value"].as_a.each do |f|
  icon = f["folder"]? ? "📁" : "📄"
  name = f["name"].to_s[0..42].ljust(43)
  size = f["size"]?.try(&.as_i64) || 0_i64
  puts "  #{icon} #{name} #{format_size(size)}"
end

def format_size(bytes)
  case
  when bytes < 1024           then "#{bytes}B"
  when bytes < 1_048_576      then "#{(bytes / 1024.0).round(1)}KB"
  when bytes < 1_073_741_824  then "#{(bytes / 1_048_576.0).round(1)}MB"
  else                             "#{(bytes / 1_073_741_824.0).round(1)}GB"
  end
end
