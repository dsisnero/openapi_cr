require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAssignedTrainingInfo
  include Serde::Auto

  @[JSON::Field(key: "assignedUserCount")]
  property assigned_user_count : Int32?
  @[JSON::Field(key: "completedUserCount")]
  property completed_user_count : Int32?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
