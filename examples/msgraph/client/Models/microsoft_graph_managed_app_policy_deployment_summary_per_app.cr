require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppPolicyDeploymentSummaryPerApp
  include Serde::Auto

  @[JSON::Field(key: "configurationAppliedUserCount")]
  property configuration_applied_user_count : Int32?
  @[JSON::Field(key: "mobileAppIdentifier")]
  property mobile_app_identifier : MobileAppIdentifier?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
