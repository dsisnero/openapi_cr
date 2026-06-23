require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTargetResource
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "groupType")]
  property group_type : GroupType?
  property id : String?
  @[JSON::Field(key: "modifiedProperties")]
  property modified_properties : ModifiedProperty?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
