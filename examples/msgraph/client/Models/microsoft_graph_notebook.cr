require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphNotebook < OnenoteEntityHierarchyModel
  include Serde::Auto

  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "isShared")]
  property is_shared : Bool?
  property links : NotebookLinks?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sectionGroups")]
  property section_groups : Array(JSON::Any)?
  @[JSON::Field(key: "sectionGroupsUrl")]
  property section_groups_url : String?
  property sections : Array(JSON::Any)?
  @[JSON::Field(key: "sectionsUrl")]
  property sections_url : String?
  @[JSON::Field(key: "userRole")]
  property user_role : OnenoteUserRole?
end
