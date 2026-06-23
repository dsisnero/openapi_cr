require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileThreatDefenseConnector < Entity
  include Serde::Auto

  @[JSON::Field(key: "allowPartnerToCollectIOSApplicationMetadata")]
  property allow_partner_to_collectios_application_metadata : Bool?
  @[JSON::Field(key: "allowPartnerToCollectIOSPersonalApplicationMetadata")]
  property allow_partner_to_collectios_personal_application_metadata : Bool?
  @[JSON::Field(key: "androidDeviceBlockedOnMissingPartnerData")]
  property android_device_blocked_on_missing_partner_data : Bool?
  @[JSON::Field(key: "androidEnabled")]
  property android_enabled : Bool?
  @[JSON::Field(key: "androidMobileApplicationManagementEnabled")]
  property android_mobile_application_management_enabled : Bool?
  @[JSON::Field(key: "iosDeviceBlockedOnMissingPartnerData")]
  property ios_device_blocked_on_missing_partner_data : Bool?
  @[JSON::Field(key: "iosEnabled")]
  property ios_enabled : Bool?
  @[JSON::Field(key: "iosMobileApplicationManagementEnabled")]
  property ios_mobile_application_management_enabled : Bool?
  @[JSON::Field(key: "lastHeartbeatDateTime")]
  property last_heartbeat_date_time : String?
  @[JSON::Field(key: "microsoftDefenderForEndpointAttachEnabled")]
  property microsoft_defender_for_endpoint_attach_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "partnerState")]
  property partner_state : MobileThreatPartnerTenantState?
  @[JSON::Field(key: "partnerUnresponsivenessThresholdInDays")]
  property partner_unresponsiveness_threshold_in_days : Int32?
  @[JSON::Field(key: "partnerUnsupportedOsVersionBlocked")]
  property partner_unsupported_os_version_blocked : Bool?
  @[JSON::Field(key: "windowsDeviceBlockedOnMissingPartnerData")]
  property windows_device_blocked_on_missing_partner_data : Bool?
  @[JSON::Field(key: "windowsEnabled")]
  property windows_enabled : Bool?
end
