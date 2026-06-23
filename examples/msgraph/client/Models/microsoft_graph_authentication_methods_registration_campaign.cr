require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationMethodsRegistrationCampaign
  include Serde::Auto

  @[JSON::Field(key: "excludeTargets")]
  property exclude_targets : Array(JSON::Any)?
  @[JSON::Field(key: "includeTargets")]
  property include_targets : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "snoozeDurationInDays")]
  property snooze_duration_in_days : Int32?
  property state : AdvancedConfigState?
end
