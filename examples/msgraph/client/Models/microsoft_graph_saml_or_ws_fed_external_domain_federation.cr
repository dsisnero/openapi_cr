require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSamlOrWsFedExternalDomainFederation < SamlOrWsFedProvider
  include Serde::Auto

  property domains : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
