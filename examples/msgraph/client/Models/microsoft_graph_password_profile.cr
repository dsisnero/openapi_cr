require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPasswordProfile
  include Serde::Auto

  @[JSON::Field(key: "forceChangePasswordNextSignIn")]
  property force_change_password_next_sign_in : Bool?
  @[JSON::Field(key: "forceChangePasswordNextSignInWithMfa")]
  property force_change_password_next_sign_in_with_mfa : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property password : String?
end
