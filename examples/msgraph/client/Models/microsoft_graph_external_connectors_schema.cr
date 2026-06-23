require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsSchema < Entity
  include Serde::Auto

  @[JSON::Field(key: "baseType")]
  property base_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property properties : Property?
end
