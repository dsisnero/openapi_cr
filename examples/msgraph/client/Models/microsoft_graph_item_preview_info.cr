require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphItemPreviewInfo
  include Serde::Auto

  @[JSON::Field(key: "getUrl")]
  property get_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "postParameters")]
  property post_parameters : String?
  @[JSON::Field(key: "postUrl")]
  property post_url : String?
end
