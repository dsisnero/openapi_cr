# MS Graph OneDrive example using generated client pattern
#
# Generate: openapi generate -d examples/msgraph/msgraph.yaml -o examples/msgraph/client -i "/me/**"
# Run:      MSGRAPH_TOKEN=xxx crystal run examples/drive_example.cr

require "json"
require "./src/openapi"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var (Graph Explorer → Consent → Files.Read)" unless token

# === Generated client pattern ===
# client = ApiClient.with_pat(token)  # from examples/msgraph/client/ApiClient/api_client.cr
# drive  = client.me.drive.get        # → Channel(Drive)
# items  = client.me.drive.root.children.get  # → Channel(DriveItemCollectionResponse)

# === Manual adapter usage (matches generated pattern) ===
adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0",
  auth_provider: BaseBearerTokenAuthenticationProvider.new(
    BearerTokenAccessTokenProvider.new(token)
  ))

base = {"baseurl" => "https://graph.microsoft.com/v1.0"}

def get(adapter, path, base)
  ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}", path_parameters: base)
  ri.add_header("Accept", "application/json")
  JSON.parse(adapter.send(ri, String).receive)
end

# Profile
me = get(adapter, "/me", base)
puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"

# Drive info
drive = get(adapter, "/me/drive", base)
puts "Drive: #{drive["driveType"]}"
if q = drive["quota"]?
  used = q["used"]?.try(&.as_i64) || 0_i64
  total = q["total"]?.try(&.as_i64) || 0_i64
  puts "Storage: #{used / 1_048_576}MB / #{total / 1_073_741_824}GB"
end

# Root files
puts "\nOneDrive files:"
files = get(adapter, "/me/drive/root/children?$top=20&$orderby=name", base)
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
  when bytes < 10_737_418_240 then "#{(bytes / 1_073_741_824.0).round(1)}GB"
  else                             "#{(bytes / 1_073_741_824.0).round(0)}GB"
  end
end
