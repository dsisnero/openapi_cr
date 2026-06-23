require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSingleServicePrincipal < SubjectSet
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "servicePrincipalId")]
  property service_principal_id : String?
end
