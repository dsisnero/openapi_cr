# MS Graph OneDrive fluent API example
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_fluent.cr

require "json"
require "http/client"

# Instead of require "openapi" (needs library install), require directly
require "../src/openapi"
require "../src/openapi/http/stdlib_adapter"
require "../src/openapi/http/auth_provider"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

# === Generated client would do: ===
# client = ApiClient.with_pat(token)
# drive  = client.me.drive.get
# items  = client.me.drive.root.children.get

# === Fluent API using generated patterns ===
class GraphClient
  @adapter : RequestAdapter
  @base : Hash(String, String)

  def self.with_pat(token : String) : self
    auth = BaseBearerTokenAuthenticationProvider.new(
      BearerTokenAccessTokenProvider.new(token)
    )
    adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth)
    new(adapter)
  end

  def initialize(@adapter : RequestAdapter)
    @base = {"baseurl" => "https://graph.microsoft.com/v1.0"}
  end

  def me : MeEndpoint
    MeEndpoint.new(@adapter, @base)
  end
end

class MeEndpoint
  def initialize(@adapter : RequestAdapter, @base : Hash(String, String)); end

  def drive : DriveEndpoint
    DriveEndpoint.new(@adapter, @base)
  end

  def get : JSON::Any
    get_json("/me")
  end

  private def get_json(path : String) : JSON::Any
    ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}", path_parameters: @base)
    ri.add_header("Accept", "application/json")
    JSON.parse(@adapter.send(ri, String).receive)
  end
end

class DriveEndpoint
  def initialize(@adapter : RequestAdapter, @base : Hash(String, String)); end

  def get : JSON::Any
    get_json("/me/drive")
  end

  def root : RootEndpoint
    RootEndpoint.new(@adapter, @base)
  end

  private def get_json(path : String) : JSON::Any
    ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}", path_parameters: @base)
    ri.add_header("Accept", "application/json")
    JSON.parse(@adapter.send(ri, String).receive)
  end
end

class RootEndpoint
  def initialize(@adapter : RequestAdapter, @base : Hash(String, String)); end

  def children : ChildrenEndpoint
    ChildrenEndpoint.new(@adapter, @base)
  end
end

class ChildrenEndpoint
  def initialize(@adapter : RequestAdapter, @base : Hash(String, String)); end

  def get(top : Int32 = 20) : JSON::Any
    ri = RequestInfo.new(http_method: "GET",
      url_template: "{+baseurl}/me/drive/root/children?$top=#{top}&$orderby=name",
      path_parameters: @base)
    ri.add_header("Accept", "application/json")
    JSON.parse(@adapter.send(ri, String).receive)
  end
end

# === Run ===
client = GraphClient.with_pat(token)

# Fluent API calls
me = client.me.get
puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"

drive = client.me.drive.get
puts "Drive: #{drive["driveType"]}"

files = client.me.drive.root.children.get(20)
puts "\nOneDrive files:"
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
