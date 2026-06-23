require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppRoleAssignment < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "appRoleId")]
  property app_role_id : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "principalDisplayName")]
  property principal_display_name : String?
  @[JSON::Field(key: "principalId")]
  property principal_id : String?
  @[JSON::Field(key: "principalType")]
  property principal_type : String?
  @[JSON::Field(key: "resourceDisplayName")]
  property resource_display_name : String?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
end
