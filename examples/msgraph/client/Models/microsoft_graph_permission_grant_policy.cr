require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPermissionGrantPolicy < PolicyBase
  include Serde::Auto

  property excludes : Array(JSON::Any)?
  property includes : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
