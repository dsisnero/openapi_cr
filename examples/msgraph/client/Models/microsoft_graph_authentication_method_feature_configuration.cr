require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationMethodFeatureConfiguration
  include Serde::Auto

  @[JSON::Field(key: "excludeTarget")]
  property exclude_target : FeatureTarget?
  @[JSON::Field(key: "includeTarget")]
  property include_target : FeatureTarget?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : AdvancedConfigState?
end
