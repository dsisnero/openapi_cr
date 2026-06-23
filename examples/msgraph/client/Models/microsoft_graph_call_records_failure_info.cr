require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsFailureInfo
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property reason : String?
  property stage : FailureStage?
end
