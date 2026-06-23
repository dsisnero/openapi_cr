require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAdministrativeUnit < DirectoryObject
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property extensions : Array(JSON::Any)?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scopedRoleMembers")]
  property scoped_role_members : Array(JSON::Any)?
  property visibility : String?
end
