# MS Graph OneDrive using the generated LocalGraphClient fluent builders
# Usage: MSGRAPH_TOKEN=xxx crystal run examples/drive_fluent.cr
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

config = OpenApi::Http::RequestConfiguration.new
config.query_parameters = {"$top" => "15", "$orderby" => "name"} of String => String
children = client.drives[drive_id].items["root"].children.get(config).receive?
abort "Failed to list OneDrive root children" unless children

puts "#{me.display_name} (#{me.mail || me.user_principal_name})"
puts "Drive: #{drive.drive_type}"
(children.value || [] of Models::DriveItem).each do |file|
  icon = file.folder ? "📁" : "📄"
  name = (file.name || "?").to_s[0..42].ljust(43)
  size = file.size || 0_i64
  puts "  #{icon} #{name} #{format_size(size)}"
end

def format_size(bytes : Int64) : String
  case
  when bytes < 1024          then "#{bytes}B"
  when bytes < 1_048_576     then "#{(bytes / 1024.0).round(1)}KB"
  when bytes < 1_073_741_824 then "#{(bytes / 1_048_576.0).round(1)}MB"
  else                            "#{(bytes / 1_073_741_824.0).round(1)}GB"
  end
end
