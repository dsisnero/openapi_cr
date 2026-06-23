require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCopyNotebookModel
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : String?
  @[JSON::Field(key: "createdByIdentity")]
  property created_by_identity : IdentitySet?
  @[JSON::Field(key: "createdTime")]
  property created_time : String?
  property id : String?
  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "isShared")]
  property is_shared : Bool?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : String?
  @[JSON::Field(key: "lastModifiedByIdentity")]
  property last_modified_by_identity : IdentitySet?
  @[JSON::Field(key: "lastModifiedTime")]
  property last_modified_time : String?
  property links : NotebookLinks?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sectionGroupsUrl")]
  property section_groups_url : String?
  @[JSON::Field(key: "sectionsUrl")]
  property sections_url : String?
  @[JSON::Field(key: "self")]
  property self_escaped : String?
  @[JSON::Field(key: "userRole")]
  property user_role : OnenoteUserRole?
end
