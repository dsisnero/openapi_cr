require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphContentType < Entity
  include Serde::Auto

  @[JSON::Field(key: "associatedHubsUrls")]
  property associated_hubs_urls : Array(String)?
  property base : ContentType?
  @[JSON::Field(key: "baseTypes")]
  property base_types : Array(JSON::Any)?
  @[JSON::Field(key: "columnLinks")]
  property column_links : Array(JSON::Any)?
  @[JSON::Field(key: "columnPositions")]
  property column_positions : Array(JSON::Any)?
  property columns : Array(JSON::Any)?
  property description : String?
  @[JSON::Field(key: "documentSet")]
  property document_set : DocumentSet?
  @[JSON::Field(key: "documentTemplate")]
  property document_template : DocumentSetContent?
  property group : String?
  property hidden : Bool?
  @[JSON::Field(key: "inheritedFrom")]
  property inherited_from : ItemReference?
  @[JSON::Field(key: "isBuiltIn")]
  property is_built_in : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property order : ContentTypeOrder?
  @[JSON::Field(key: "parentId")]
  property parent_id : String?
  @[JSON::Field(key: "propagateChanges")]
  property propagate_changes : Bool?
  @[JSON::Field(key: "readOnly")]
  property read_only : Bool?
  property sealed : Bool?
end
