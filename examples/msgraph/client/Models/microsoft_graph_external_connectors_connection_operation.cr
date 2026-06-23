require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsConnectionOperation < Entity
  include Serde::Auto

  property error : PublicError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : ConnectionOperationStatus?
end
