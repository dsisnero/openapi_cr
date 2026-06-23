require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAndroidLobApp < ManagedMobileLobApp
  include Serde::Auto

  @[JSON::Field(key: "minimumSupportedOperatingSystem")]
  property minimum_supported_operating_system : AndroidMinimumOperatingSystem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "packageId")]
  property package_id : String?
  @[JSON::Field(key: "versionCode")]
  property version_code : String?
  @[JSON::Field(key: "versionName")]
  property version_name : String?
end
