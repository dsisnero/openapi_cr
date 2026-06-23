require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphItemReference
  include Serde::Auto

  @[JSON::Field(key: "driveId")]
  property drive_id : String?
  @[JSON::Field(key: "driveType")]
  property drive_type : String?
  property id : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property path : String?
  @[JSON::Field(key: "shareId")]
  property share_id : String?
  @[JSON::Field(key: "sharepointIds")]
  property sharepoint_ids : SharepointIds?
  @[JSON::Field(key: "siteId")]
  property site_id : String?
end
