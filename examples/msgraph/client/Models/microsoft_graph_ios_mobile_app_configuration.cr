require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosMobileAppConfiguration < ManagedDeviceMobileAppConfiguration
  include Serde::Auto

  @[JSON::Field(key: "encodedSettingXml")]
  property encoded_setting_xml : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property settings : AppConfigurationSettingItem?
end
