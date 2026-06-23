require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppPolicyDeploymentSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "configurationDeployedUserCount")]
  property configuration_deployed_user_count : Int32?
  @[JSON::Field(key: "configurationDeploymentSummaryPerApp")]
  property configuration_deployment_summary_per_app : ManagedAppPolicyDeploymentSummaryPerApp?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastRefreshTime")]
  property last_refresh_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property version : String?
end
