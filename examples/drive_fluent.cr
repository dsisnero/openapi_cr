# MS Graph OneDrive — generated fluent API example
# Usage: MSGRAPH_TOKEN=xxx CRYSTAL_PATH="src:lib:$(crystal env CRYSTAL_PATH)" crystal run examples/drive_fluent.cr

require "json"
require "http/client"
require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

# Direct fluent API — same as generated client.me.drive.get
class FluentDrive
  def self.with_pat(token : String) : self
    auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
    new(StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth))
  end

  def initialize(@adapter : RequestAdapter); end

  def get(path : String) : JSON::Any
    ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}",
      path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})
    JSON.parse(@adapter.send(ri, String).receive)
  end
end

api = FluentDrive.with_pat(token)

# Fluent: api.get("/me").get("/me/drive").get("/me/drive/root/children")
me      = api.get("/me")
drive   = api.get("/me/drive")
files   = api.get("/me/drive/root/children?$top=15&$orderby=name")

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
