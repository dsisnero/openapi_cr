require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServiceHealth < Entity
  include Serde::Auto

  property issues : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property service : String?
  property status : ServiceHealthStatus?
end
