require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServiceHealthIssue < ServiceAnnouncementBase
  include Serde::Auto

  property classification : ServiceHealthClassificationType?
  property feature : String?
  @[JSON::Field(key: "featureGroup")]
  property feature_group : String?
  @[JSON::Field(key: "impactDescription")]
  property impact_description : String?
  @[JSON::Field(key: "isResolved")]
  property is_resolved : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property origin : ServiceHealthOrigin?
  property posts : Array(JSON::Any)?
  property service : String?
  property status : ServiceHealthStatus?
end
