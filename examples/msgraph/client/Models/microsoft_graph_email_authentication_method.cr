require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEmailAuthenticationMethod < AuthenticationMethod
  include Serde::Auto

  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
