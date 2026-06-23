require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedApp < MobileApp
  include Serde::Auto

  @[JSON::Field(key: "appAvailability")]
  property app_availability : ManagedAppAvailability?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property version : String?
end
