require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMicrosoftStoreForBusinessApp < MobileApp
  include Serde::Auto

  @[JSON::Field(key: "licenseType")]
  property license_type : MicrosoftStoreForBusinessLicenseType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "packageIdentityName")]
  property package_identity_name : String?
  @[JSON::Field(key: "productKey")]
  property product_key : String?
  @[JSON::Field(key: "totalLicenseCount")]
  property total_license_count : Int32?
  @[JSON::Field(key: "usedLicenseCount")]
  property used_license_count : Int32?
end
