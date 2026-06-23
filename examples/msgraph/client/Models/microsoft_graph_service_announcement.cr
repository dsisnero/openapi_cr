require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServiceAnnouncement < Entity
  include Serde::Auto

  @[JSON::Field(key: "healthOverviews")]
  property health_overviews : Array(JSON::Any)?
  property issues : Array(JSON::Any)?
  property messages : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
