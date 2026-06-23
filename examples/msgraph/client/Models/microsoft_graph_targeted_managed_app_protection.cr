require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTargetedManagedAppProtection < ManagedAppProtection
  include Serde::Auto

  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "isAssigned")]
  property is_assigned : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
