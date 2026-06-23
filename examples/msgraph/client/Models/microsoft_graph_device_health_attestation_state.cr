require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceHealthAttestationState
  include Serde::Auto

  @[JSON::Field(key: "attestationIdentityKey")]
  property attestation_identity_key : String?
  @[JSON::Field(key: "bitLockerStatus")]
  property bit_locker_status : String?
  @[JSON::Field(key: "bootAppSecurityVersion")]
  property boot_app_security_version : String?
  @[JSON::Field(key: "bootDebugging")]
  property boot_debugging : String?
  @[JSON::Field(key: "bootManagerSecurityVersion")]
  property boot_manager_security_version : String?
  @[JSON::Field(key: "bootManagerVersion")]
  property boot_manager_version : String?
  @[JSON::Field(key: "bootRevisionListInfo")]
  property boot_revision_list_info : String?
  @[JSON::Field(key: "codeIntegrity")]
  property code_integrity : String?
  @[JSON::Field(key: "codeIntegrityCheckVersion")]
  property code_integrity_check_version : String?
  @[JSON::Field(key: "codeIntegrityPolicy")]
  property code_integrity_policy : String?
  @[JSON::Field(key: "contentNamespaceUrl")]
  property content_namespace_url : String?
  @[JSON::Field(key: "contentVersion")]
  property content_version : String?
  @[JSON::Field(key: "dataExcutionPolicy")]
  property data_excution_policy : String?
  @[JSON::Field(key: "deviceHealthAttestationStatus")]
  property device_health_attestation_status : String?
  @[JSON::Field(key: "earlyLaunchAntiMalwareDriverProtection")]
  property early_launch_anti_malware_driver_protection : String?
  @[JSON::Field(key: "healthAttestationSupportedStatus")]
  property health_attestation_supported_status : String?
  @[JSON::Field(key: "healthStatusMismatchInfo")]
  property health_status_mismatch_info : String?
  @[JSON::Field(key: "issuedDateTime")]
  property issued_date_time : String?
  @[JSON::Field(key: "lastUpdateDateTime")]
  property last_update_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operatingSystemKernelDebugging")]
  property operating_system_kernel_debugging : String?
  @[JSON::Field(key: "operatingSystemRevListInfo")]
  property operating_system_rev_list_info : String?
  property pcr0 : String?
  @[JSON::Field(key: "pcrHashAlgorithm")]
  property pcr_hash_algorithm : String?
  @[JSON::Field(key: "resetCount")]
  property reset_count : Int32?
  @[JSON::Field(key: "restartCount")]
  property restart_count : Int32?
  @[JSON::Field(key: "safeMode")]
  property safe_mode : String?
  @[JSON::Field(key: "secureBoot")]
  property secure_boot : String?
  @[JSON::Field(key: "secureBootConfigurationPolicyFingerPrint")]
  property secure_boot_configuration_policy_finger_print : String?
  @[JSON::Field(key: "testSigning")]
  property test_signing : String?
  @[JSON::Field(key: "tpmVersion")]
  property tpm_version : String?
  @[JSON::Field(key: "virtualSecureMode")]
  property virtual_secure_mode : String?
  @[JSON::Field(key: "windowsPE")]
  property windows_pe : String?
end
