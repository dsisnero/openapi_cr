require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedIOSLobApp < ManagedMobileLobApp
  include Serde::Auto

  @[JSON::Field(key: "applicableDeviceType")]
  property applicable_device_type : IosDeviceType?
  @[JSON::Field(key: "buildNumber")]
  property build_number : String?
  @[JSON::Field(key: "bundleId")]
  property bundle_id : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "minimumSupportedOperatingSystem")]
  property minimum_supported_operating_system : IosMinimumOperatingSystem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "versionNumber")]
  property version_number : String?
end
