require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphList < BaseItem
  include Serde::Auto

  property columns : Array(JSON::Any)?
  @[JSON::Field(key: "contentTypes")]
  property content_types : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property drive : Drive?
  property items : Array(JSON::Any)?
  property list : ListInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  @[JSON::Field(key: "sharepointIds")]
  property sharepoint_ids : SharepointIds?
  property subscriptions : Array(JSON::Any)?
  property system : SystemFacet?
end
