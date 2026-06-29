# MS Graph list personal contacts
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/list_contacts.cr
#
# Requires token with Contacts.Read scope consented in Graph Explorer.

require "json"
require "../src/openapi"
require "../src/openapi/http/auth_provider"
require "../src/openapi/http/stdlib_adapter"

include OpenApi::Http

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var (valid JWT from Graph Explorer → Access Token tab)" unless token

auth = BaseBearerTokenAuthenticationProvider.new(BearerTokenAccessTokenProvider.new(token))
adapter = StdlibRequestAdapter.new("https://graph.microsoft.com/v1.0", auth_provider: auth)

def api(adapter, path)
  ri = RequestInfo.new(http_method: "GET", url_template: "{+baseurl}#{path}",
    path_parameters: {"baseurl" => "https://graph.microsoft.com/v1.0"})
  ri.add_header("Accept", "application/json")
  body = adapter.send(ri, String).receive?
  raise "Request failed for #{path}" unless body
  JSON.parse(body)
end

contacts = api(adapter, "/me/contacts?$top=50&$orderby=givenName")

if contacts["value"].as_a.empty?
  puts "No contacts found."
  exit
end

# Header
puts
puts "  %-15s %-15s %-15s %-20s %s" % ["First", "Last", "Middle", "Phone", "Email"]
puts "  %s" % ("-" * 90)

contacts["value"].as_a.each do |c|
  first  = c["givenName"]?.try(&.to_s) || ""
  last   = c["surname"]?.try(&.to_s) || ""
  middle = c["middleName"]?.try(&.to_s) || ""

  phones = [] of String
  c["businessPhones"]?.try(&.as_a).try(&.each { |p| phones << p.to_s })
  c["homePhones"]?.try(&.as_a).try(&.each { |p| phones << "🏠#{p}" })
  c["mobilePhone"]?.try { |p| phones << "📱#{p}" }

  email = ""
  emails = c["emailAddresses"]?.try(&.as_a)
  if emails && !emails.empty?
    e = emails[0]
    email = "#{e["name"]} <#{e["address"]}>"
  end

  phone = phones.first? || ""
  puts "  %-15s %-15s %-15s %-20s %s" % [first, last, middle, phone, email]
end

puts
