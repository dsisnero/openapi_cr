require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCommsOperation < Entity
  include Serde::Auto

  @[JSON::Field(key: "clientContext")]
  property client_context : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resultInfo")]
  property result_info : ResultInfo?
  property status : OperationStatus?
end
