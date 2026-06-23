require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMailboxSettings
  include Serde::Auto

  @[JSON::Field(key: "archiveFolder")]
  property archive_folder : String?
  @[JSON::Field(key: "automaticRepliesSetting")]
  property automatic_replies_setting : AutomaticRepliesSetting?
  @[JSON::Field(key: "dateFormat")]
  property date_format : String?
  @[JSON::Field(key: "delegateMeetingMessageDeliveryOptions")]
  property delegate_meeting_message_delivery_options : DelegateMeetingMessageDeliveryOptions?
  property language : LocaleInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "timeFormat")]
  property time_format : String?
  @[JSON::Field(key: "timeZone")]
  property time_zone : String?
  @[JSON::Field(key: "userPurpose")]
  property user_purpose : UserPurpose?
  @[JSON::Field(key: "workingHours")]
  property working_hours : WorkingHours?
end
