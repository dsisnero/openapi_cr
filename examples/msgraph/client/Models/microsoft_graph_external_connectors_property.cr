require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsProperty
  include Serde::Auto

  property aliases : Array(String)?
  @[JSON::Field(key: "isQueryable")]
  property is_queryable : Bool?
  @[JSON::Field(key: "isRefinable")]
  property is_refinable : Bool?
  @[JSON::Field(key: "isRetrievable")]
  property is_retrievable : Bool?
  @[JSON::Field(key: "isSearchable")]
  property is_searchable : Bool?
  property labels : Label?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : PropertyType?
end
