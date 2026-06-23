require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphVppToken < Entity
  include Serde::Auto

  @[JSON::Field(key: "appleId")]
  property apple_id : String?
  @[JSON::Field(key: "automaticallyUpdateApps")]
  property automatically_update_apps : Bool?
  @[JSON::Field(key: "countryOrRegion")]
  property country_or_region : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "lastSyncDateTime")]
  property last_sync_date_time : String?
  @[JSON::Field(key: "lastSyncStatus")]
  property last_sync_status : VppTokenSyncStatus?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "organizationName")]
  property organization_name : String?
  property state : VppTokenState?
  property token : String?
  @[JSON::Field(key: "vppTokenAccountType")]
  property vpp_token_account_type : VppTokenAccountType?
end
