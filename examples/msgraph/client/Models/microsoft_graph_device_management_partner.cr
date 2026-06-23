require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagementPartner < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "groupsRequiringPartnerEnrollment")]
  property groups_requiring_partner_enrollment : DeviceManagementPartnerAssignment?
  @[JSON::Field(key: "isConfigured")]
  property is_configured : Bool?
  @[JSON::Field(key: "lastHeartbeatDateTime")]
  property last_heartbeat_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "partnerAppType")]
  property partner_app_type : DeviceManagementPartnerAppType?
  @[JSON::Field(key: "partnerState")]
  property partner_state : DeviceManagementPartnerTenantState?
  @[JSON::Field(key: "singleTenantAppId")]
  property single_tenant_app_id : String?
  @[JSON::Field(key: "whenPartnerDevicesWillBeMarkedAsNonCompliantDateTime")]
  property when_partner_devices_will_be_marked_as_non_compliant_date_time : String?
  @[JSON::Field(key: "whenPartnerDevicesWillBeRemovedDateTime")]
  property when_partner_devices_will_be_removed_date_time : String?
end
