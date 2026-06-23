require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTargetedManagedAppConfiguration < ManagedAppConfiguration
  include Serde::Auto

  property apps : Array(JSON::Any)?
  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "deployedAppCount")]
  property deployed_app_count : Int32?
  @[JSON::Field(key: "deploymentSummary")]
  property deployment_summary : ManagedAppPolicyDeploymentSummary?
  @[JSON::Field(key: "isAssigned")]
  property is_assigned : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
