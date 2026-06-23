require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceComplianceScheduledActionForRule < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "ruleName")]
  property rule_name : String?
  @[JSON::Field(key: "scheduledActionConfigurations")]
  property scheduled_action_configurations : Array(JSON::Any)?
end
