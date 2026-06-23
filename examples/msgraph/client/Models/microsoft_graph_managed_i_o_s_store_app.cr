require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedIOSStoreApp < ManagedApp
  include Serde::Auto

  @[JSON::Field(key: "appStoreUrl")]
  property app_store_url : String?
  @[JSON::Field(key: "applicableDeviceType")]
  property applicable_device_type : IosDeviceType?
  @[JSON::Field(key: "bundleId")]
  property bundle_id : String?
  @[JSON::Field(key: "minimumSupportedOperatingSystem")]
  property minimum_supported_operating_system : IosMinimumOperatingSystem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
