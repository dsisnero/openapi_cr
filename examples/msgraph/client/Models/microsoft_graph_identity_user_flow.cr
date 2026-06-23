require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphIdentityUserFlow < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userFlowType")]
  property user_flow_type : UserFlowType?
  @[JSON::Field(key: "userFlowTypeVersion")]
  property user_flow_type_version : ReferenceNumeric?
end
