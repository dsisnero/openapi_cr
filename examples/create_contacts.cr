# MS Graph create personal contact using the generated LocalGraphClient
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/create_contacts.cr
#
# Creates a contact in the user's personal contacts folder.
# Requires a Microsoft Graph token with Contacts.ReadWrite scope. The client is
# generated from examples/msgraph/local_examples.json (a bounded subset of the
# Microsoft Graph v1.0 schema).

require "./msgraph/local_client/local_graph_client"

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

email = Models::EmailAddress.new(
  name: "Pavel Bansky",
  address: "pavelb@fabrikam.onmicrosoft.com"
)
contact = Models::Contact.new(
  given_name: "Pavel",
  surname: "Bansky",
  email_addresses: [email] of Models::EmailAddress,
  business_phones: ["+1 732 555 0102"] of String
)

result = LocalGraphClient.with_pat(token).me.contacts.post(contact).receive?
abort "Failed to create contact" unless result

puts "Created contact: #{result.display_name} (#{result.id})"
