require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAndroidStoreApp < ManagedApp
  include Serde::Auto

  @[JSON::Field(key: "appStoreUrl")]
  property app_store_url : String?
  @[JSON::Field(key: "minimumSupportedOperatingSystem")]
  property minimum_supported_operating_system : AndroidMinimumOperatingSystem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "packageId")]
  property package_id : String?
end
