# MS Graph OneDrive — verified working
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_example.cr

require "json"
require "http/client"

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

client = HTTP::Client.new("graph.microsoft.com", tls: true)
h = HTTP::Headers{"Authorization" => "Bearer #{token}"}

def api(c, h, path)
  r = c.get(path, headers: h)
  raise "HTTP #{r.status_code}" unless r.success?
  JSON.parse(r.body)
end

me    = api(client, h, "/v1.0/me")
drive = api(client, h, "/v1.0/me/drive")
files = api(client, h, "/v1.0/me/drive/root/children?$top=15")

puts "#{me["displayName"]} (#{me["mail"] || me["userPrincipalName"]})"
puts "Drive: #{drive["driveType"]}"
files["value"].as_a.each do |f|
  icon = f["folder"]? ? "📁" : "📄"
  puts "  #{icon} #{f["name"]}"
end
