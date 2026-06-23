require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConfigurationManagerClientEnabledFeatures
  include Serde::Auto

  @[JSON::Field(key: "compliancePolicy")]
  property compliance_policy : Bool?
  @[JSON::Field(key: "deviceConfiguration")]
  property device_configuration : Bool?
  property inventory : Bool?
  @[JSON::Field(key: "modernApps")]
  property modern_apps : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceAccess")]
  property resource_access : Bool?
  @[JSON::Field(key: "windowsUpdateForBusiness")]
  property windows_update_for_business : Bool?
end
