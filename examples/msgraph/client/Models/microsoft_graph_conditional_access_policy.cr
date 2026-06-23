require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessPolicy < Entity
  include Serde::Auto

  property conditions : ConditionalAccessConditionSet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "grantControls")]
  property grant_controls : ConditionalAccessGrantControls?
  @[JSON::Field(key: "modifiedDateTime")]
  property modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sessionControls")]
  property session_controls : ConditionalAccessSessionControls?
  property state : ConditionalAccessPolicyState?
end
