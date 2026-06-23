require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsSession < Entity
  include Serde::Auto

  property callee : Endpoint?
  property caller : Endpoint?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "failureInfo")]
  property failure_info : FailureInfo?
  property modalities : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property segments : Array(JSON::Any)?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
