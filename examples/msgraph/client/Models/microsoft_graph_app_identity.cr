require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppIdentity
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "servicePrincipalId")]
  property service_principal_id : String?
  @[JSON::Field(key: "servicePrincipalName")]
  property service_principal_name : String?
end
