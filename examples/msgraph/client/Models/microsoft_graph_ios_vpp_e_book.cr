require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosVppEBook < ManagedEBook
  include Serde::Auto

  @[JSON::Field(key: "appleId")]
  property apple_id : String?
  property genres : Array(String)?
  property language : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property seller : String?
  @[JSON::Field(key: "totalLicenseCount")]
  property total_license_count : Int32?
  @[JSON::Field(key: "usedLicenseCount")]
  property used_license_count : Int32?
  @[JSON::Field(key: "vppOrganizationName")]
  property vpp_organization_name : String?
  @[JSON::Field(key: "vppTokenId")]
  property vpp_token_id : String?
end
