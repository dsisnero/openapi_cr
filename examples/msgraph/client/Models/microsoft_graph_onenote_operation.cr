require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenoteOperation < Operation
  include Serde::Auto

  property error : OnenoteOperationError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "percentComplete")]
  property percent_complete : String?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
  @[JSON::Field(key: "resourceLocation")]
  property resource_location : String?
end
