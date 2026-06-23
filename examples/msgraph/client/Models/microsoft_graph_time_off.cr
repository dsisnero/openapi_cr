require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTimeOff < ChangeTrackedEntity
  include Serde::Auto

  @[JSON::Field(key: "draftTimeOff")]
  property draft_time_off : TimeOffItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sharedTimeOff")]
  property shared_time_off : TimeOffItem?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
