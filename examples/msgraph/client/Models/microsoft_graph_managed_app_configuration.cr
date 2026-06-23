require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppConfiguration < ManagedAppPolicy
  include Serde::Auto

  @[JSON::Field(key: "customSettings")]
  property custom_settings : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
