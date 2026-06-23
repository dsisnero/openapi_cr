require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermsOfUseContainer < Entity
  include Serde::Auto

  @[JSON::Field(key: "agreementAcceptances")]
  property agreement_acceptances : Array(JSON::Any)?
  property agreements : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
