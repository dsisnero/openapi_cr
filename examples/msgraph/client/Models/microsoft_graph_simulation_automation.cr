require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSimulationAutomation < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : EmailIdentity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : EmailIdentity?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "lastRunDateTime")]
  property last_run_date_time : String?
  @[JSON::Field(key: "nextRunDateTime")]
  property next_run_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property runs : Array(JSON::Any)?
  property status : SimulationAutomationStatus?
end
