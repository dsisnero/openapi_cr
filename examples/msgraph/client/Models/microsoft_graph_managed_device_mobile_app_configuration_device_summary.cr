require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedDeviceMobileAppConfigurationDeviceSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "configurationVersion")]
  property configuration_version : Int32?
  @[JSON::Field(key: "errorCount")]
  property error_count : Int32?
  @[JSON::Field(key: "failedCount")]
  property failed_count : Int32?
  @[JSON::Field(key: "lastUpdateDateTime")]
  property last_update_date_time : String?
  @[JSON::Field(key: "notApplicableCount")]
  property not_applicable_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "pendingCount")]
  property pending_count : Int32?
  @[JSON::Field(key: "successCount")]
  property success_count : Int32?
end
