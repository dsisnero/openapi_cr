require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessPolicyDetail
  include Serde::Auto

  property conditions : ConditionalAccessConditionSet?
  @[JSON::Field(key: "grantControls")]
  property grant_controls : ConditionalAccessGrantControls?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sessionControls")]
  property session_controls : ConditionalAccessSessionControls?
end
