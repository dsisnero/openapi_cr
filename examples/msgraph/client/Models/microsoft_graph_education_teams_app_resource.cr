require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationTeamsAppResource < EducationResource
  include Serde::Auto

  @[JSON::Field(key: "appIconWebUrl")]
  property app_icon_web_url : String?
  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamsEmbeddedContentUrl")]
  property teams_embedded_content_url : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
