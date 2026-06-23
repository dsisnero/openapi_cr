require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityUserFlowAttribute < Entity
  include Serde::Auto

  @[JSON::Field(key: "dataType")]
  property data_type : IdentityUserFlowAttributeDataType?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userFlowAttributeType")]
  property user_flow_attribute_type : IdentityUserFlowAttributeType?
end
