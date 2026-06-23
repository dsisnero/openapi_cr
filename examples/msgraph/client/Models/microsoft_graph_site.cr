require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSite < BaseItem
  include Serde::Auto

  property analytics : ItemAnalytics?
  property columns : Array(JSON::Any)?
  @[JSON::Field(key: "contentTypes")]
  property content_types : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property drive : Drive?
  property drives : Array(JSON::Any)?
  property error : PublicError?
  @[JSON::Field(key: "externalColumns")]
  property external_columns : Array(JSON::Any)?
  property items : Array(JSON::Any)?
  property lists : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property onenote : Onenote?
  property operations : Array(JSON::Any)?
  property permissions : Array(JSON::Any)?
  property root : Root?
  @[JSON::Field(key: "sharepointIds")]
  property sharepoint_ids : SharepointIds?
  @[JSON::Field(key: "siteCollection")]
  property site_collection : SiteCollection?
  property sites : Array(JSON::Any)?
  @[JSON::Field(key: "termStore")]
  property term_store : Store?
  @[JSON::Field(key: "termStores")]
  property term_stores : Array(JSON::Any)?
end
