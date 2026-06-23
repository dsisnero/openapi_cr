require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsUniversalAppX < MobileLobApp
  include Serde::Auto

  @[JSON::Field(key: "applicableArchitectures")]
  property applicable_architectures : WindowsArchitecture?
  @[JSON::Field(key: "applicableDeviceTypes")]
  property applicable_device_types : WindowsDeviceType?
  @[JSON::Field(key: "committedContainedApps")]
  property committed_contained_apps : Array(JSON::Any)?
  @[JSON::Field(key: "identityName")]
  property identity_name : String?
  @[JSON::Field(key: "identityPublisherHash")]
  property identity_publisher_hash : String?
  @[JSON::Field(key: "identityResourceIdentifier")]
  property identity_resource_identifier : String?
  @[JSON::Field(key: "identityVersion")]
  property identity_version : String?
  @[JSON::Field(key: "isBundle")]
  property is_bundle : Bool?
  @[JSON::Field(key: "minimumSupportedOperatingSystem")]
  property minimum_supported_operating_system : WindowsMinimumOperatingSystem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
