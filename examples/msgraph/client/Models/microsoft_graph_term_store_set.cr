require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreSet < Entity
  include Serde::Auto

  property children : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "localizedNames")]
  property localized_names : LocalizedName?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentGroup")]
  property parent_group : Group?
  property properties : KeyValue?
  property relations : Array(JSON::Any)?
  property terms : Array(JSON::Any)?
end
