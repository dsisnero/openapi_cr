require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkTag < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "memberCount")]
  property member_count : Int32?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tagType")]
  property tag_type : TeamworkTagType?
  @[JSON::Field(key: "teamId")]
  property team_id : String?
end
