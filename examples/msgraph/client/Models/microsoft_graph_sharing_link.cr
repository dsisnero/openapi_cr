require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharingLink
  include Serde::Auto

  property application : Identity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "preventsDownload")]
  property prevents_download : Bool?
  property scope : String?
  property type : String?
  @[JSON::Field(key: "webHtml")]
  property web_html : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
