require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEventMessageRequest < EventMessage
  include Serde::Auto

  @[JSON::Field(key: "allowNewTimeProposals")]
  property allow_new_time_proposals : Bool?
  @[JSON::Field(key: "meetingRequestType")]
  property meeting_request_type : MeetingRequestType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "previousEndDateTime")]
  property previous_end_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "previousLocation")]
  property previous_location : Location?
  @[JSON::Field(key: "previousStartDateTime")]
  property previous_start_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "responseRequested")]
  property response_requested : Bool?
end
