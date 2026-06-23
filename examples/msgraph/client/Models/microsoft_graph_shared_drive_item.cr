require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharedDriveItem < BaseItem
  include Serde::Auto

  @[JSON::Field(key: "driveItem")]
  property drive_item : DriveItem?
  property items : Array(JSON::Any)?
  property list : List?
  @[JSON::Field(key: "listItem")]
  property list_item : ListItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : IdentitySet?
  property permission : Permission?
  property root : DriveItem?
  property site : Site?
end
