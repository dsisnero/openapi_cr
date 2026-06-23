require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenoteOperationError
  include Serde::Auto

  property code : String?
  property message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
