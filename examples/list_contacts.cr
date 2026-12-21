# MS Graph list personal contacts using the generated LocalGraphClient
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/list_contacts.cr
#
# Requires a token with Contacts.Read scope. The client is generated from
# examples/msgraph/local_examples.json (a bounded subset of the Microsoft Graph
# v1.0 schema).

require "./msgraph/local_client/local_graph_client"

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var (valid JWT from Graph Explorer → Access Token tab)" unless token

config = OpenApi::Http::RequestConfiguration.new
config.query_parameters = {"$top" => "50", "$orderby" => "givenName"} of String => String
response = LocalGraphClient.with_pat(token).me.contacts.get(config).receive?
abort "Failed to list contacts" unless response

contacts = response.value || [] of Models::Contact
if contacts.empty?
  puts "No contacts found."
  exit
end

puts
puts "  %-15s %-15s %-15s %-20s %s" % ["First", "Last", "Middle", "Phone", "Email"]
puts "  %s" % ("-" * 90)

contacts.each do |contact|
  first = contact.given_name || ""
  last = contact.surname || ""
  middle = contact.middle_name || ""

  phones = [] of String
  contact.business_phones.try(&.each { |phone| phones << phone })
  contact.home_phones.try(&.each { |phone| phones << "🏠#{phone}" })
  if mobile = contact.mobile_phone
    phones << "📱#{mobile}"
  end

  email = ""
  if addresses = contact.email_addresses
    if address = addresses.first?
      email = "#{address.name} <#{address.address}>"
    end
  end

  phone = phones.first? || ""
  puts "  %-15s %-15s %-15s %-20s %s" % [first, last, middle, phone, email]
end

puts
