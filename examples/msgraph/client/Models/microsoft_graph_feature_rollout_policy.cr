require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFeatureRolloutPolicy < Entity
  include Serde::Auto

  @[JSON::Field(key: "appliesTo")]
  property applies_to : Array(JSON::Any)?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property feature : StagedFeatureName?
  @[JSON::Field(key: "isAppliedToOrganization")]
  property is_applied_to_organization : Bool?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
