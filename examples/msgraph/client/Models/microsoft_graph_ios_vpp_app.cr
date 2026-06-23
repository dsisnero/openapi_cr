require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosVppApp < MobileApp
  include Serde::Auto

  @[JSON::Field(key: "appStoreUrl")]
  property app_store_url : String?
  @[JSON::Field(key: "applicableDeviceType")]
  property applicable_device_type : IosDeviceType?
  @[JSON::Field(key: "bundleId")]
  property bundle_id : String?
  @[JSON::Field(key: "licensingType")]
  property licensing_type : VppLicensingType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "releaseDateTime")]
  property release_date_time : String?
  @[JSON::Field(key: "totalLicenseCount")]
  property total_license_count : Int32?
  @[JSON::Field(key: "usedLicenseCount")]
  property used_license_count : Int32?
  @[JSON::Field(key: "vppTokenAccountType")]
  property vpp_token_account_type : VppTokenAccountType?
  @[JSON::Field(key: "vppTokenAppleId")]
  property vpp_token_apple_id : String?
  @[JSON::Field(key: "vppTokenOrganizationName")]
  property vpp_token_organization_name : String?
end
