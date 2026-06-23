require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMicrosoftAuthenticatorAuthenticationMethodConfiguration < AuthenticationMethodConfiguration
  include Serde::Auto

  @[JSON::Field(key: "featureSettings")]
  property feature_settings : MicrosoftAuthenticatorFeatureSettings?
  @[JSON::Field(key: "includeTargets")]
  property include_targets : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
