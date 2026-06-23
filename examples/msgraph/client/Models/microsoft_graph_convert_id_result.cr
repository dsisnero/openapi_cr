require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConvertIdResult
  include Serde::Auto

  @[JSON::Field(key: "errorDetails")]
  property error_details : GenericError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sourceId")]
  property source_id : String?
  @[JSON::Field(key: "targetId")]
  property target_id : String?
end
