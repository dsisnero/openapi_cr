require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEditionUpgradeConfiguration < DeviceConfiguration
  include Serde::Auto

  property license : String?
  @[JSON::Field(key: "licenseType")]
  property license_type : EditionUpgradeLicenseType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productKey")]
  property product_key : String?
  @[JSON::Field(key: "targetEdition")]
  property target_edition : Windows10EditionType?
end
