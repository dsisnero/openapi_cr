require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsPstnCallLogRow
  include Serde::Auto

  @[JSON::Field(key: "callDurationSource")]
  property call_duration_source : PstnCallDurationSource?
  @[JSON::Field(key: "callId")]
  property call_id : String?
  @[JSON::Field(key: "callType")]
  property call_type : String?
  @[JSON::Field(key: "calleeNumber")]
  property callee_number : String?
  @[JSON::Field(key: "callerNumber")]
  property caller_number : String?
  property charge : Float64?
  @[JSON::Field(key: "conferenceId")]
  property conference_id : String?
  @[JSON::Field(key: "connectionCharge")]
  property connection_charge : Float64?
  property currency : String?
  @[JSON::Field(key: "destinationContext")]
  property destination_context : String?
  @[JSON::Field(key: "destinationName")]
  property destination_name : String?
  property duration : Int32?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  property id : String?
  @[JSON::Field(key: "inventoryType")]
  property inventory_type : String?
  @[JSON::Field(key: "licenseCapability")]
  property license_capability : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operator : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  @[JSON::Field(key: "tenantCountryCode")]
  property tenant_country_code : String?
  @[JSON::Field(key: "usageCountryCode")]
  property usage_country_code : String?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
