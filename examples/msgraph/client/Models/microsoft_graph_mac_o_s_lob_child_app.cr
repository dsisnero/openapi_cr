require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSLobChildApp
  include Serde::Auto

  @[JSON::Field(key: "buildNumber")]
  property build_number : String?
  @[JSON::Field(key: "bundleId")]
  property bundle_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "versionNumber")]
  property version_number : String?
end
