require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphComplianceManagementPartner < Entity
  include Serde::Auto

  @[JSON::Field(key: "androidEnrollmentAssignments")]
  property android_enrollment_assignments : ComplianceManagementPartnerAssignment?
  @[JSON::Field(key: "androidOnboarded")]
  property android_onboarded : Bool?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "iosEnrollmentAssignments")]
  property ios_enrollment_assignments : ComplianceManagementPartnerAssignment?
  @[JSON::Field(key: "iosOnboarded")]
  property ios_onboarded : Bool?
  @[JSON::Field(key: "lastHeartbeatDateTime")]
  property last_heartbeat_date_time : String?
  @[JSON::Field(key: "macOsEnrollmentAssignments")]
  property mac_os_enrollment_assignments : ComplianceManagementPartnerAssignment?
  @[JSON::Field(key: "macOsOnboarded")]
  property mac_os_onboarded : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "partnerState")]
  property partner_state : DeviceManagementPartnerTenantState?
end
