require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenoteSection < OnenoteEntityHierarchyModel
  include Serde::Auto

  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  property links : SectionLinks?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property pages : Array(JSON::Any)?
  @[JSON::Field(key: "pagesUrl")]
  property pages_url : String?
  @[JSON::Field(key: "parentNotebook")]
  property parent_notebook : Notebook?
  @[JSON::Field(key: "parentSectionGroup")]
  property parent_section_group : SectionGroup?
end
