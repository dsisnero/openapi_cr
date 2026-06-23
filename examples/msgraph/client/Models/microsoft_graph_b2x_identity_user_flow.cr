require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphB2xIdentityUserFlow < IdentityUserFlow
  include Serde::Auto

  @[JSON::Field(key: "apiConnectorConfiguration")]
  property api_connector_configuration : UserFlowApiConnectorConfiguration?
  @[JSON::Field(key: "identityProviders")]
  property identity_providers : Array(JSON::Any)?
  property languages : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userAttributeAssignments")]
  property user_attribute_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "userFlowIdentityProviders")]
  property user_flow_identity_providers : Array(JSON::Any)?
end
