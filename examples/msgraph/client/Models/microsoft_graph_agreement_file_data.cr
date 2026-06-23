require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAgreementFileData
  include Serde::Auto

  property data : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
