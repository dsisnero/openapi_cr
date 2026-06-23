require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamSummary
  include Serde::Auto

  @[JSON::Field(key: "guestsCount")]
  property guests_count : Int32?
  @[JSON::Field(key: "membersCount")]
  property members_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "ownersCount")]
  property owners_count : Int32?
end
