require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityApiConnector < Entity
  include Serde::Auto

  @[JSON::Field(key: "authenticationConfiguration")]
  property authentication_configuration : ApiAuthenticationConfigurationBase?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "targetUrl")]
  property target_url : String?
end
