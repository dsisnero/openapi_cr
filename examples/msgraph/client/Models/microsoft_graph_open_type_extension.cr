require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOpenTypeExtension < Extension
  include Serde::Auto

  @[JSON::Field(key: "extensionName")]
  property extension_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
