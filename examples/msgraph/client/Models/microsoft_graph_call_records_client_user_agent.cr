require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsClientUserAgent < UserAgent
  include Serde::Auto

  @[JSON::Field(key: "azureADAppId")]
  property azuread_app_id : String?
  @[JSON::Field(key: "communicationServiceId")]
  property communication_service_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property platform : ClientPlatform?
  @[JSON::Field(key: "productFamily")]
  property product_family : ProductFamily?
end
