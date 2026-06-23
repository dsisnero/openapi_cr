require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsExternalItemContent
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : ExternalItemContentType?
  property value : String?
end
