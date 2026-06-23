require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreGroup < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentSiteId")]
  property parent_site_id : String?
  property scope : TermGroupScope?
  property sets : Array(JSON::Any)?
end
