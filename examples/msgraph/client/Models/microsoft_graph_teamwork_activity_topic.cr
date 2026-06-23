require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkActivityTopic
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property source : TeamworkActivityTopicSource?
  property value : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
