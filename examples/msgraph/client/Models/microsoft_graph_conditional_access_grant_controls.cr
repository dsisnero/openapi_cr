require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessGrantControls
  include Serde::Auto

  @[JSON::Field(key: "builtInControls")]
  property built_in_controls : Array(JSON::Any)?
  @[JSON::Field(key: "customAuthenticationFactors")]
  property custom_authentication_factors : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operator : String?
  @[JSON::Field(key: "termsOfUse")]
  property terms_of_use : Array(String)?
end
