require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAutomaticRepliesSetting
  include Serde::Auto

  @[JSON::Field(key: "externalAudience")]
  property external_audience : ExternalAudienceScope?
  @[JSON::Field(key: "externalReplyMessage")]
  property external_reply_message : String?
  @[JSON::Field(key: "internalReplyMessage")]
  property internal_reply_message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduledEndDateTime")]
  property scheduled_end_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "scheduledStartDateTime")]
  property scheduled_start_date_time : DateTimeTimeZone?
  property status : AutomaticRepliesStatus?
end
