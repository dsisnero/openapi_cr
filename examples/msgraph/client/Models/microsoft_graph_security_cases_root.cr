require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityCasesRoot < Entity
  include Serde::Auto

  @[JSON::Field(key: "ediscoveryCases")]
  property ediscovery_cases : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
