require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsConfiguration
  include Serde::Auto

  @[JSON::Field(key: "authorizedAppIds")]
  property authorized_app_ids : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
