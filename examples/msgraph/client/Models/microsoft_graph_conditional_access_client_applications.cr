require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessClientApplications
  include Serde::Auto

  @[JSON::Field(key: "excludeServicePrincipals")]
  property exclude_service_principals : Array(String)?
  @[JSON::Field(key: "includeServicePrincipals")]
  property include_service_principals : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
