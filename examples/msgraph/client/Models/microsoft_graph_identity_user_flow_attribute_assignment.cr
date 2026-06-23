require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityUserFlowAttributeAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isOptional")]
  property is_optional : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "requiresVerification")]
  property requires_verification : Bool?
  @[JSON::Field(key: "userAttribute")]
  property user_attribute : IdentityUserFlowAttribute?
  @[JSON::Field(key: "userAttributeValues")]
  property user_attribute_values : UserAttributeValuesItem?
  @[JSON::Field(key: "userInputType")]
  property user_input_type : IdentityUserFlowAttributeInputType?
end
