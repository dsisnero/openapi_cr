require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtection < ManagedAppPolicy
  include Serde::Auto

  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "azureRightsManagementServicesAllowed")]
  property azure_rights_management_services_allowed : Bool?
  @[JSON::Field(key: "dataRecoveryCertificate")]
  property data_recovery_certificate : WindowsInformationProtectionDataRecoveryCertificate?
  @[JSON::Field(key: "enforcementLevel")]
  property enforcement_level : WindowsInformationProtectionEnforcementLevel?
  @[JSON::Field(key: "enterpriseDomain")]
  property enterprise_domain : String?
  @[JSON::Field(key: "enterpriseInternalProxyServers")]
  property enterprise_internal_proxy_servers : WindowsInformationProtectionResourceCollection?
  @[JSON::Field(key: "enterpriseNetworkDomainNames")]
  property enterprise_network_domain_names : WindowsInformationProtectionResourceCollection?
  @[JSON::Field(key: "enterpriseProtectedDomainNames")]
  property enterprise_protected_domain_names : WindowsInformationProtectionResourceCollection?
  @[JSON::Field(key: "enterpriseProxiedDomains")]
  property enterprise_proxied_domains : WindowsInformationProtectionProxiedDomainCollection?
  @[JSON::Field(key: "enterpriseProxyServers")]
  property enterprise_proxy_servers : WindowsInformationProtectionResourceCollection?
  @[JSON::Field(key: "enterpriseProxyServersAreAuthoritative")]
  property enterprise_proxy_servers_are_authoritative : Bool?
  @[JSON::Field(key: "enterpriseIPRanges")]
  property enterpriseip_ranges : WindowsInformationProtectionIPRangeCollection?
  @[JSON::Field(key: "enterpriseIPRangesAreAuthoritative")]
  property enterpriseip_ranges_are_authoritative : Bool?
  @[JSON::Field(key: "exemptAppLockerFiles")]
  property exempt_app_locker_files : Array(JSON::Any)?
  @[JSON::Field(key: "exemptApps")]
  property exempt_apps : WindowsInformationProtectionApp?
  @[JSON::Field(key: "iconsVisible")]
  property icons_visible : Bool?
  @[JSON::Field(key: "indexingEncryptedStoresOrItemsBlocked")]
  property indexing_encrypted_stores_or_items_blocked : Bool?
  @[JSON::Field(key: "isAssigned")]
  property is_assigned : Bool?
  @[JSON::Field(key: "neutralDomainResources")]
  property neutral_domain_resources : WindowsInformationProtectionResourceCollection?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "protectedAppLockerFiles")]
  property protected_app_locker_files : Array(JSON::Any)?
  @[JSON::Field(key: "protectedApps")]
  property protected_apps : WindowsInformationProtectionApp?
  @[JSON::Field(key: "protectionUnderLockConfigRequired")]
  property protection_under_lock_config_required : Bool?
  @[JSON::Field(key: "revokeOnUnenrollDisabled")]
  property revoke_on_unenroll_disabled : Bool?
  @[JSON::Field(key: "rightsManagementServicesTemplateId")]
  property rights_management_services_template_id : String?
  @[JSON::Field(key: "smbAutoEncryptedFileExtensions")]
  property smb_auto_encrypted_file_extensions : WindowsInformationProtectionResourceCollection?
end
