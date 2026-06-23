require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchRequest
  include Serde::Auto

  @[JSON::Field(key: "aggregationFilters")]
  property aggregation_filters : Array(String)?
  property aggregations : AggregationOption?
  @[JSON::Field(key: "contentSources")]
  property content_sources : Array(String)?
  @[JSON::Field(key: "enableTopResults")]
  property enable_top_results : Bool?
  @[JSON::Field(key: "entityTypes")]
  property entity_types : EntityType?
  property fields : Array(String)?
  property from : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property query : SearchQuery?
  @[JSON::Field(key: "queryAlterationOptions")]
  property query_alteration_options : SearchAlterationOptions?
  property region : String?
  @[JSON::Field(key: "resultTemplateOptions")]
  property result_template_options : ResultTemplateOption?
  @[JSON::Field(key: "sharePointOneDriveOptions")]
  property share_point_one_drive_options : SharePointOneDriveOptions?
  property size : Int32?
  @[JSON::Field(key: "sortProperties")]
  property sort_properties : SortProperty?
end
