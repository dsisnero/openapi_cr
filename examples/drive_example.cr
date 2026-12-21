# MS Graph OneDrive using the generated LocalGraphClient
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_example.cr
#
# The client is generated from examples/msgraph/local_examples.json (a bounded
# subset of the Microsoft Graph v1.0 schema).

require "./msgraph/local_client/local_graph_client"

token = ENV["MSGRAPH_TOKEN"]?
abort "Set MSGRAPH_TOKEN env var" unless token

client = LocalGraphClient.with_pat(token)

me = client.me.get.receive?
abort "Failed to get the current user" unless me

drive = client.me.drive.get.receive?
abort "Failed to get the OneDrive drive" unless drive

drive_id = drive.id
abort "Drive response did not include an id" unless drive_id

children = client.drives[drive_id].items["root"].children.get.receive?
abort "Failed to list OneDrive root children" unless children

puts "#{me.display_name} (#{me.mail || me.user_principal_name})"
puts "Drive: #{drive.drive_type}"
(children.value || [] of Models::DriveItem).each do |file|
  icon = file.folder ? "📁" : "📄"
  puts "  #{icon} #{file.name}"
end
