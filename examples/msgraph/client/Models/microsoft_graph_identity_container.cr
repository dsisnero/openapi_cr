require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityContainer < Entity
  include Serde::Auto

  @[JSON::Field(key: "apiConnectors")]
  property api_connectors : Array(JSON::Any)?
  @[JSON::Field(key: "b2xUserFlows")]
  property b2x_user_flows : Array(JSON::Any)?
  @[JSON::Field(key: "conditionalAccess")]
  property conditional_access : ConditionalAccessRoot?
  @[JSON::Field(key: "identityProviders")]
  property identity_providers : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userFlowAttributes")]
  property user_flow_attributes : Array(JSON::Any)?
end
