require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthentication < Entity
  include Serde::Auto

  @[JSON::Field(key: "emailMethods")]
  property email_methods : Array(JSON::Any)?
  @[JSON::Field(key: "fido2Methods")]
  property fido2_methods : Array(JSON::Any)?
  property methods : Array(JSON::Any)?
  @[JSON::Field(key: "microsoftAuthenticatorMethods")]
  property microsoft_authenticator_methods : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  @[JSON::Field(key: "passwordMethods")]
  property password_methods : Array(JSON::Any)?
  @[JSON::Field(key: "phoneMethods")]
  property phone_methods : Array(JSON::Any)?
  @[JSON::Field(key: "softwareOathMethods")]
  property software_oath_methods : Array(JSON::Any)?
  @[JSON::Field(key: "temporaryAccessPassMethods")]
  property temporary_access_pass_methods : Array(JSON::Any)?
  @[JSON::Field(key: "windowsHelloForBusinessMethods")]
  property windows_hello_for_business_methods : Array(JSON::Any)?
end
