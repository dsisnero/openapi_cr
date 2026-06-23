require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPhoneAuthenticationMethod < AuthenticationMethod
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "phoneNumber")]
  property phone_number : String?
  @[JSON::Field(key: "phoneType")]
  property phone_type : AuthenticationPhoneType?
  @[JSON::Field(key: "smsSignInState")]
  property sms_sign_in_state : AuthenticationMethodSignInState?
end
