require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationMethodsPolicy < Entity
  include Serde::Auto

  @[JSON::Field(key: "authenticationMethodConfigurations")]
  property authentication_method_configurations : Array(JSON::Any)?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "policyVersion")]
  property policy_version : String?
  @[JSON::Field(key: "reconfirmationInDays")]
  property reconfirmation_in_days : Int32?
  @[JSON::Field(key: "registrationEnforcement")]
  property registration_enforcement : RegistrationEnforcement?
end
