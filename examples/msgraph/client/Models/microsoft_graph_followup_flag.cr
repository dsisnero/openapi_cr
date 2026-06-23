require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFollowupFlag
  include Serde::Auto

  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "dueDateTime")]
  property due_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "flagStatus")]
  property flag_status : FollowupFlagStatus?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : DateTimeTimeZone?
end
