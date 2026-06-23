require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenoteResource < OnenoteEntityBaseModel
  include Serde::Auto

  property content : Bytes?
  @[JSON::Field(key: "contentUrl")]
  property content_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
