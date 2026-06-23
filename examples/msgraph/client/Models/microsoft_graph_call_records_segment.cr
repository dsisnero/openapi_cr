require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsSegment < Entity
  include Serde::Auto

  property callee : Endpoint?
  property caller : Endpoint?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "failureInfo")]
  property failure_info : FailureInfo?
  property media : Media?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
