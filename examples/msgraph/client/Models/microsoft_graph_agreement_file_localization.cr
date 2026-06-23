require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAgreementFileLocalization < AgreementFileProperties
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property versions : Array(JSON::Any)?
end
