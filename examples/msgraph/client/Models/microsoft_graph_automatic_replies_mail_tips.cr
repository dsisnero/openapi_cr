require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAutomaticRepliesMailTips
  include Serde::Auto

  property message : String?
  @[JSON::Field(key: "messageLanguage")]
  property message_language : LocaleInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduledEndTime")]
  property scheduled_end_time : DateTimeTimeZone?
  @[JSON::Field(key: "scheduledStartTime")]
  property scheduled_start_time : DateTimeTimeZone?
end
