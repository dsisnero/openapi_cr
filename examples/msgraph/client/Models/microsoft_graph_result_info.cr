require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResultInfo
  include Serde::Auto

  property code : Int32?
  property message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property subcode : Int32?
end
