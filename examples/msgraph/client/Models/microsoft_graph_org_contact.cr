require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOrgContact < DirectoryObject
  include Serde::Auto

  property addresses : PhysicalOfficeAddress?
  @[JSON::Field(key: "companyName")]
  property company_name : String?
  property department : String?
  @[JSON::Field(key: "directReports")]
  property direct_reports : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "givenName")]
  property given_name : String?
  @[JSON::Field(key: "jobTitle")]
  property job_title : String?
  property mail : String?
  @[JSON::Field(key: "mailNickname")]
  property mail_nickname : String?
  property manager : DirectoryObject?
  @[JSON::Field(key: "memberOf")]
  property member_of : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onPremisesLastSyncDateTime")]
  property on_premises_last_sync_date_time : String?
  @[JSON::Field(key: "onPremisesProvisioningErrors")]
  property on_premises_provisioning_errors : OnPremisesProvisioningError?
  @[JSON::Field(key: "onPremisesSyncEnabled")]
  property on_premises_sync_enabled : Bool?
  property phones : Phone?
  @[JSON::Field(key: "proxyAddresses")]
  property proxy_addresses : Array(String)?
  property surname : String?
  @[JSON::Field(key: "transitiveMemberOf")]
  property transitive_member_of : Array(JSON::Any)?
end
