require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOfferShiftRequest < ScheduleChangeRequest
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recipientActionDateTime")]
  property recipient_action_date_time : String?
  @[JSON::Field(key: "recipientActionMessage")]
  property recipient_action_message : String?
  @[JSON::Field(key: "recipientUserId")]
  property recipient_user_id : String?
  @[JSON::Field(key: "senderShiftId")]
  property sender_shift_id : String?
end
