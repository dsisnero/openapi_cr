require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsApp < Entity
  include Serde::Auto

  @[JSON::Field(key: "appDefinitions")]
  property app_definitions : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "distributionMethod")]
  property distribution_method : TeamsAppDistributionMethod?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
