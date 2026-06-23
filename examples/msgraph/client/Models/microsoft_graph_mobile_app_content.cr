require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileAppContent < Entity
  include Serde::Auto

  @[JSON::Field(key: "containedApps")]
  property contained_apps : Array(JSON::Any)?
  property files : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
