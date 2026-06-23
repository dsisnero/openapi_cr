require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphReport
  include Serde::Auto

  property content : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
