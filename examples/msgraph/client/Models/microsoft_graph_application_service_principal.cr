require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApplicationServicePrincipal
  include Serde::Auto

  property application : Application?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "servicePrincipal")]
  property service_principal : ServicePrincipal?
end
