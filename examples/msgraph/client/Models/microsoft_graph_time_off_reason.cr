require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTimeOffReason < ChangeTrackedEntity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "iconType")]
  property icon_type : TimeOffReasonIconType?
  @[JSON::Field(key: "isActive")]
  property is_active : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
