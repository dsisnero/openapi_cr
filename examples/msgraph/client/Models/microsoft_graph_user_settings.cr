require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserSettings < Entity
  include Serde::Auto

  @[JSON::Field(key: "contributionToContentDiscoveryAsOrganizationDisabled")]
  property contribution_to_content_discovery_as_organization_disabled : Bool?
  @[JSON::Field(key: "contributionToContentDiscoveryDisabled")]
  property contribution_to_content_discovery_disabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "shiftPreferences")]
  property shift_preferences : ShiftPreferences?
end
