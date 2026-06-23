require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppStatusRaw < ManagedAppStatus
  include Serde::Auto

  property content : Json?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
