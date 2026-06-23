require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMicrosoftAuthenticatorFeatureSettings
  include Serde::Auto

  @[JSON::Field(key: "displayAppInformationRequiredState")]
  property display_app_information_required_state : AuthenticationMethodFeatureConfiguration?
  @[JSON::Field(key: "displayLocationInformationRequiredState")]
  property display_location_information_required_state : AuthenticationMethodFeatureConfiguration?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
