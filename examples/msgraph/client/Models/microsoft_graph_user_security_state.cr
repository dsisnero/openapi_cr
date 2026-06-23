require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserSecurityState
  include Serde::Auto

  @[JSON::Field(key: "aadUserId")]
  property aad_user_id : String?
  @[JSON::Field(key: "accountName")]
  property account_name : String?
  @[JSON::Field(key: "domainName")]
  property domain_name : String?
  @[JSON::Field(key: "emailRole")]
  property email_role : EmailRole?
  @[JSON::Field(key: "isVpn")]
  property is_vpn : Bool?
  @[JSON::Field(key: "logonDateTime")]
  property logon_date_time : String?
  @[JSON::Field(key: "logonId")]
  property logon_id : String?
  @[JSON::Field(key: "logonIp")]
  property logon_ip : String?
  @[JSON::Field(key: "logonLocation")]
  property logon_location : String?
  @[JSON::Field(key: "logonType")]
  property logon_type : LogonType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onPremisesSecurityIdentifier")]
  property on_premises_security_identifier : String?
  @[JSON::Field(key: "riskScore")]
  property risk_score : String?
  @[JSON::Field(key: "userAccountType")]
  property user_account_type : UserAccountSecurityType?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
