require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphItemActivity < Entity
  include Serde::Auto

  property access : AccessAction?
  @[JSON::Field(key: "activityDateTime")]
  property activity_date_time : String?
  property actor : IdentitySet?
  @[JSON::Field(key: "driveItem")]
  property drive_item : DriveItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
