require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10EndpointProtectionConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "appLockerApplicationControl")]
  property app_locker_application_control : AppLockerApplicationControlType?
  @[JSON::Field(key: "applicationGuardAllowPersistence")]
  property application_guard_allow_persistence : Bool?
  @[JSON::Field(key: "applicationGuardAllowPrintToLocalPrinters")]
  property application_guard_allow_print_to_local_printers : Bool?
  @[JSON::Field(key: "applicationGuardAllowPrintToNetworkPrinters")]
  property application_guard_allow_print_to_network_printers : Bool?
  @[JSON::Field(key: "applicationGuardAllowPrintToPDF")]
  property application_guard_allow_print_to_pdf : Bool?
  @[JSON::Field(key: "applicationGuardAllowPrintToXPS")]
  property application_guard_allow_print_to_xps : Bool?
  @[JSON::Field(key: "applicationGuardBlockClipboardSharing")]
  property application_guard_block_clipboard_sharing : ApplicationGuardBlockClipboardSharingType?
  @[JSON::Field(key: "applicationGuardBlockFileTransfer")]
  property application_guard_block_file_transfer : ApplicationGuardBlockFileTransferType?
  @[JSON::Field(key: "applicationGuardBlockNonEnterpriseContent")]
  property application_guard_block_non_enterprise_content : Bool?
  @[JSON::Field(key: "applicationGuardEnabled")]
  property application_guard_enabled : Bool?
  @[JSON::Field(key: "applicationGuardForceAuditing")]
  property application_guard_force_auditing : Bool?
  @[JSON::Field(key: "bitLockerDisableWarningForOtherDiskEncryption")]
  property bit_locker_disable_warning_for_other_disk_encryption : Bool?
  @[JSON::Field(key: "bitLockerEnableStorageCardEncryptionOnMobile")]
  property bit_locker_enable_storage_card_encryption_on_mobile : Bool?
  @[JSON::Field(key: "bitLockerEncryptDevice")]
  property bit_locker_encrypt_device : Bool?
  @[JSON::Field(key: "bitLockerRemovableDrivePolicy")]
  property bit_locker_removable_drive_policy : BitLockerRemovableDrivePolicy?
  @[JSON::Field(key: "defenderAdditionalGuardedFolders")]
  property defender_additional_guarded_folders : Array(String)?
  @[JSON::Field(key: "defenderAttackSurfaceReductionExcludedPaths")]
  property defender_attack_surface_reduction_excluded_paths : Array(String)?
  @[JSON::Field(key: "defenderExploitProtectionXml")]
  property defender_exploit_protection_xml : Bytes?
  @[JSON::Field(key: "defenderExploitProtectionXmlFileName")]
  property defender_exploit_protection_xml_file_name : String?
  @[JSON::Field(key: "defenderGuardedFoldersAllowedAppPaths")]
  property defender_guarded_folders_allowed_app_paths : Array(String)?
  @[JSON::Field(key: "defenderSecurityCenterBlockExploitProtectionOverride")]
  property defender_security_center_block_exploit_protection_override : Bool?
  @[JSON::Field(key: "firewallBlockStatefulFTP")]
  property firewall_block_stateful_ftp : Bool?
  @[JSON::Field(key: "firewallCertificateRevocationListCheckMethod")]
  property firewall_certificate_revocation_list_check_method : FirewallCertificateRevocationListCheckMethodType?
  @[JSON::Field(key: "firewallIdleTimeoutForSecurityAssociationInSeconds")]
  property firewall_idle_timeout_for_security_association_in_seconds : Int32?
  @[JSON::Field(key: "firewallMergeKeyingModuleSettings")]
  property firewall_merge_keying_module_settings : Bool?
  @[JSON::Field(key: "firewallPacketQueueingMethod")]
  property firewall_packet_queueing_method : FirewallPacketQueueingMethodType?
  @[JSON::Field(key: "firewallPreSharedKeyEncodingMethod")]
  property firewall_pre_shared_key_encoding_method : FirewallPreSharedKeyEncodingMethodType?
  @[JSON::Field(key: "firewallProfileDomain")]
  property firewall_profile_domain : WindowsFirewallNetworkProfile?
  @[JSON::Field(key: "firewallProfilePrivate")]
  property firewall_profile_private : WindowsFirewallNetworkProfile?
  @[JSON::Field(key: "firewallProfilePublic")]
  property firewall_profile_public : WindowsFirewallNetworkProfile?
  @[JSON::Field(key: "firewallIPSecExemptionsAllowDHCP")]
  property firewallip_sec_exemptions_allow_dhcp : Bool?
  @[JSON::Field(key: "firewallIPSecExemptionsAllowICMP")]
  property firewallip_sec_exemptions_allow_icmp : Bool?
  @[JSON::Field(key: "firewallIPSecExemptionsAllowNeighborDiscovery")]
  property firewallip_sec_exemptions_allow_neighbor_discovery : Bool?
  @[JSON::Field(key: "firewallIPSecExemptionsAllowRouterDiscovery")]
  property firewallip_sec_exemptions_allow_router_discovery : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "smartScreenBlockOverrideForFiles")]
  property smart_screen_block_override_for_files : Bool?
  @[JSON::Field(key: "smartScreenEnableInShell")]
  property smart_screen_enable_in_shell : Bool?
end
