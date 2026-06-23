require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppliedConditionalAccessPolicy
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "enforcedGrantControls")]
  property enforced_grant_controls : Array(String)?
  @[JSON::Field(key: "enforcedSessionControls")]
  property enforced_session_controls : Array(String)?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property result : AppliedConditionalAccessPolicyResult?
end
