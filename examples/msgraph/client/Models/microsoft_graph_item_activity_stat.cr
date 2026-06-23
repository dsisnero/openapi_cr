require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphItemActivityStat < Entity
  include Serde::Auto

  property access : ItemActionStat?
  property activities : Array(JSON::Any)?
  property create : ItemActionStat?
  property delete : ItemActionStat?
  property edit : ItemActionStat?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "incompleteData")]
  property incomplete_data : IncompleteData?
  @[JSON::Field(key: "isTrending")]
  property is_trending : Bool?
  property move : ItemActionStat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
