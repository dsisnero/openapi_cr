require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsDirectRoutingLogRow
  include Serde::Auto

  @[JSON::Field(key: "callEndSubReason")]
  property call_end_sub_reason : Int32?
  @[JSON::Field(key: "callType")]
  property call_type : String?
  @[JSON::Field(key: "calleeNumber")]
  property callee_number : String?
  @[JSON::Field(key: "callerNumber")]
  property caller_number : String?
  @[JSON::Field(key: "correlationId")]
  property correlation_id : String?
  property duration : Int32?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "failureDateTime")]
  property failure_date_time : String?
  @[JSON::Field(key: "finalSipCode")]
  property final_sip_code : Int32?
  @[JSON::Field(key: "finalSipCodePhrase")]
  property final_sip_code_phrase : String?
  property id : String?
  @[JSON::Field(key: "inviteDateTime")]
  property invite_date_time : String?
  @[JSON::Field(key: "mediaBypassEnabled")]
  property media_bypass_enabled : Bool?
  @[JSON::Field(key: "mediaPathLocation")]
  property media_path_location : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "signalingLocation")]
  property signaling_location : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  @[JSON::Field(key: "successfulCall")]
  property successful_call : Bool?
  @[JSON::Field(key: "trunkFullyQualifiedDomainName")]
  property trunk_fully_qualified_domain_name : String?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
