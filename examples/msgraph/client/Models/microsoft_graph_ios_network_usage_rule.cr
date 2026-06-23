require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosNetworkUsageRule
  include Serde::Auto

  @[JSON::Field(key: "cellularDataBlockWhenRoaming")]
  property cellular_data_block_when_roaming : Bool?
  @[JSON::Field(key: "cellularDataBlocked")]
  property cellular_data_blocked : Bool?
  @[JSON::Field(key: "managedApps")]
  property managed_apps : AppListItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
