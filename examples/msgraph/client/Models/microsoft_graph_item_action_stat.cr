require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphItemActionStat
  include Serde::Auto

  @[JSON::Field(key: "actionCount")]
  property action_count : Int32?
  @[JSON::Field(key: "actorCount")]
  property actor_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
