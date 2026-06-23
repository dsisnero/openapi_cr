require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBasicAuthentication < ApiAuthenticationConfigurationBase
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property password : String?
  property username : String?
end
