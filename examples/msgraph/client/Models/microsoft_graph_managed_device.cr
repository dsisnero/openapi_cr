require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedDevice < Entity
  include Serde::Auto

  @[JSON::Field(key: "activationLockBypassCode")]
  property activation_lock_bypass_code : String?
  @[JSON::Field(key: "androidSecurityPatchLevel")]
  property android_security_patch_level : String?
  @[JSON::Field(key: "azureADDeviceId")]
  property azuread_device_id : String?
  @[JSON::Field(key: "azureADRegistered")]
  property azuread_registered : Bool?
  @[JSON::Field(key: "complianceGracePeriodExpirationDateTime")]
  property compliance_grace_period_expiration_date_time : String?
  @[JSON::Field(key: "complianceState")]
  property compliance_state : ComplianceState?
  @[JSON::Field(key: "configurationManagerClientEnabledFeatures")]
  property configuration_manager_client_enabled_features : ConfigurationManagerClientEnabledFeatures?
  @[JSON::Field(key: "deviceActionResults")]
  property device_action_results : DeviceActionResult?
  @[JSON::Field(key: "deviceCategory")]
  property device_category : DeviceCategory?
  @[JSON::Field(key: "deviceCategoryDisplayName")]
  property device_category_display_name : String?
  @[JSON::Field(key: "deviceCompliancePolicyStates")]
  property device_compliance_policy_states : Array(JSON::Any)?
  @[JSON::Field(key: "deviceConfigurationStates")]
  property device_configuration_states : Array(JSON::Any)?
  @[JSON::Field(key: "deviceEnrollmentType")]
  property device_enrollment_type : DeviceEnrollmentType?
  @[JSON::Field(key: "deviceHealthAttestationState")]
  property device_health_attestation_state : DeviceHealthAttestationState?
  @[JSON::Field(key: "deviceName")]
  property device_name : String?
  @[JSON::Field(key: "deviceRegistrationState")]
  property device_registration_state : DeviceRegistrationState?
  @[JSON::Field(key: "easActivated")]
  property eas_activated : Bool?
  @[JSON::Field(key: "easActivationDateTime")]
  property eas_activation_date_time : String?
  @[JSON::Field(key: "easDeviceId")]
  property eas_device_id : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "enrolledDateTime")]
  property enrolled_date_time : String?
  @[JSON::Field(key: "ethernetMacAddress")]
  property ethernet_mac_address : String?
  @[JSON::Field(key: "exchangeAccessState")]
  property exchange_access_state : DeviceManagementExchangeAccessState?
  @[JSON::Field(key: "exchangeAccessStateReason")]
  property exchange_access_state_reason : DeviceManagementExchangeAccessStateReason?
  @[JSON::Field(key: "exchangeLastSuccessfulSyncDateTime")]
  property exchange_last_successful_sync_date_time : String?
  @[JSON::Field(key: "freeStorageSpaceInBytes")]
  property free_storage_space_in_bytes : Int32?
  property iccid : String?
  property imei : String?
  @[JSON::Field(key: "isEncrypted")]
  property is_encrypted : Bool?
  @[JSON::Field(key: "isSupervised")]
  property is_supervised : Bool?
  @[JSON::Field(key: "jailBroken")]
  property jail_broken : String?
  @[JSON::Field(key: "lastSyncDateTime")]
  property last_sync_date_time : String?
  @[JSON::Field(key: "managedDeviceName")]
  property managed_device_name : String?
  @[JSON::Field(key: "managedDeviceOwnerType")]
  property managed_device_owner_type : ManagedDeviceOwnerType?
  @[JSON::Field(key: "managementAgent")]
  property management_agent : ManagementAgentType?
  @[JSON::Field(key: "managementCertificateExpirationDate")]
  property management_certificate_expiration_date : String?
  property manufacturer : String?
  property meid : String?
  property model : String?
  property notes : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operatingSystem")]
  property operating_system : String?
  @[JSON::Field(key: "osVersion")]
  property os_version : String?
  @[JSON::Field(key: "partnerReportedThreatState")]
  property partner_reported_threat_state : ManagedDevicePartnerReportedHealthState?
  @[JSON::Field(key: "phoneNumber")]
  property phone_number : String?
  @[JSON::Field(key: "physicalMemoryInBytes")]
  property physical_memory_in_bytes : Int32?
  @[JSON::Field(key: "remoteAssistanceSessionErrorDetails")]
  property remote_assistance_session_error_details : String?
  @[JSON::Field(key: "remoteAssistanceSessionUrl")]
  property remote_assistance_session_url : String?
  @[JSON::Field(key: "requireUserEnrollmentApproval")]
  property require_user_enrollment_approval : Bool?
  @[JSON::Field(key: "serialNumber")]
  property serial_number : String?
  @[JSON::Field(key: "subscriberCarrier")]
  property subscriber_carrier : String?
  @[JSON::Field(key: "totalStorageSpaceInBytes")]
  property total_storage_space_in_bytes : Int32?
  property udid : String?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
  property users : Array(JSON::Any)?
  @[JSON::Field(key: "wiFiMacAddress")]
  property wi_fi_mac_address : String?
end
