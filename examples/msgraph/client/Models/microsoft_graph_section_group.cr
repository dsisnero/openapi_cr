require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSectionGroup < OnenoteEntityHierarchyModel
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentNotebook")]
  property parent_notebook : Notebook?
  @[JSON::Field(key: "parentSectionGroup")]
  property parent_section_group : SectionGroup?
  @[JSON::Field(key: "sectionGroups")]
  property section_groups : Array(JSON::Any)?
  @[JSON::Field(key: "sectionGroupsUrl")]
  property section_groups_url : String?
  property sections : Array(JSON::Any)?
  @[JSON::Field(key: "sectionsUrl")]
  property sections_url : String?
end
