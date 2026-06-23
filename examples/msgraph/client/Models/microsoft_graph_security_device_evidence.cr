require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityDeviceEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "azureAdDeviceId")]
  property azure_ad_device_id : String?
  @[JSON::Field(key: "defenderAvStatus")]
  property defender_av_status : DefenderAvStatus?
  @[JSON::Field(key: "deviceDnsName")]
  property device_dns_name : String?
  @[JSON::Field(key: "firstSeenDateTime")]
  property first_seen_date_time : String?
  @[JSON::Field(key: "healthStatus")]
  property health_status : DeviceHealthStatus?
  @[JSON::Field(key: "loggedOnUsers")]
  property logged_on_users : LoggedOnUser?
  @[JSON::Field(key: "mdeDeviceId")]
  property mde_device_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onboardingStatus")]
  property onboarding_status : OnboardingStatus?
  @[JSON::Field(key: "osBuild")]
  property os_build : Int32?
  @[JSON::Field(key: "osPlatform")]
  property os_platform : String?
  @[JSON::Field(key: "rbacGroupId")]
  property rbac_group_id : Int32?
  @[JSON::Field(key: "rbacGroupName")]
  property rbac_group_name : String?
  @[JSON::Field(key: "riskScore")]
  property risk_score : DeviceRiskScore?
  property version : String?
  @[JSON::Field(key: "vmMetadata")]
  property vm_metadata : VmMetadata?
end
