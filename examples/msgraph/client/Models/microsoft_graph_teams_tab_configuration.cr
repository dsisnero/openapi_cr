require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsTabConfiguration
  include Serde::Auto

  @[JSON::Field(key: "contentUrl")]
  property content_url : String?
  @[JSON::Field(key: "entityId")]
  property entity_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "removeUrl")]
  property remove_url : String?
  @[JSON::Field(key: "websiteUrl")]
  property website_url : String?
end
