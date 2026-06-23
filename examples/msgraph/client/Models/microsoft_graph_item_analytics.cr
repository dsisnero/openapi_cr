require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphItemAnalytics < Entity
  include Serde::Auto

  @[JSON::Field(key: "allTime")]
  property all_time : ItemActivityStat?
  @[JSON::Field(key: "itemActivityStats")]
  property item_activity_stats : Array(JSON::Any)?
  @[JSON::Field(key: "lastSevenDays")]
  property last_seven_days : ItemActivityStat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
