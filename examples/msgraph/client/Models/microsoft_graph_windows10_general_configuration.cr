require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10GeneralConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "accountsBlockAddingNonMicrosoftAccountEmail")]
  property accounts_block_adding_non_microsoft_account_email : Bool?
  @[JSON::Field(key: "antiTheftModeBlocked")]
  property anti_theft_mode_blocked : Bool?
  @[JSON::Field(key: "appsAllowTrustedAppsSideloading")]
  property apps_allow_trusted_apps_sideloading : StateManagementSetting?
  @[JSON::Field(key: "appsBlockWindowsStoreOriginatedApps")]
  property apps_block_windows_store_originated_apps : Bool?
  @[JSON::Field(key: "bluetoothAllowedServices")]
  property bluetooth_allowed_services : Array(String)?
  @[JSON::Field(key: "bluetoothBlockAdvertising")]
  property bluetooth_block_advertising : Bool?
  @[JSON::Field(key: "bluetoothBlockDiscoverableMode")]
  property bluetooth_block_discoverable_mode : Bool?
  @[JSON::Field(key: "bluetoothBlockPrePairing")]
  property bluetooth_block_pre_pairing : Bool?
  @[JSON::Field(key: "bluetoothBlocked")]
  property bluetooth_blocked : Bool?
  @[JSON::Field(key: "cameraBlocked")]
  property camera_blocked : Bool?
  @[JSON::Field(key: "cellularBlockDataWhenRoaming")]
  property cellular_block_data_when_roaming : Bool?
  @[JSON::Field(key: "cellularBlockVpn")]
  property cellular_block_vpn : Bool?
  @[JSON::Field(key: "cellularBlockVpnWhenRoaming")]
  property cellular_block_vpn_when_roaming : Bool?
  @[JSON::Field(key: "certificatesBlockManualRootCertificateInstallation")]
  property certificates_block_manual_root_certificate_installation : Bool?
  @[JSON::Field(key: "connectedDevicesServiceBlocked")]
  property connected_devices_service_blocked : Bool?
  @[JSON::Field(key: "copyPasteBlocked")]
  property copy_paste_blocked : Bool?
  @[JSON::Field(key: "cortanaBlocked")]
  property cortana_blocked : Bool?
  @[JSON::Field(key: "defenderBlockEndUserAccess")]
  property defender_block_end_user_access : Bool?
  @[JSON::Field(key: "defenderCloudBlockLevel")]
  property defender_cloud_block_level : DefenderCloudBlockLevelType?
  @[JSON::Field(key: "defenderDaysBeforeDeletingQuarantinedMalware")]
  property defender_days_before_deleting_quarantined_malware : Int32?
  @[JSON::Field(key: "defenderDetectedMalwareActions")]
  property defender_detected_malware_actions : DefenderDetectedMalwareActions?
  @[JSON::Field(key: "defenderFileExtensionsToExclude")]
  property defender_file_extensions_to_exclude : Array(String)?
  @[JSON::Field(key: "defenderFilesAndFoldersToExclude")]
  property defender_files_and_folders_to_exclude : Array(String)?
  @[JSON::Field(key: "defenderMonitorFileActivity")]
  property defender_monitor_file_activity : DefenderMonitorFileActivity?
  @[JSON::Field(key: "defenderProcessesToExclude")]
  property defender_processes_to_exclude : Array(String)?
  @[JSON::Field(key: "defenderPromptForSampleSubmission")]
  property defender_prompt_for_sample_submission : DefenderPromptForSampleSubmission?
  @[JSON::Field(key: "defenderRequireBehaviorMonitoring")]
  property defender_require_behavior_monitoring : Bool?
  @[JSON::Field(key: "defenderRequireCloudProtection")]
  property defender_require_cloud_protection : Bool?
  @[JSON::Field(key: "defenderRequireNetworkInspectionSystem")]
  property defender_require_network_inspection_system : Bool?
  @[JSON::Field(key: "defenderRequireRealTimeMonitoring")]
  property defender_require_real_time_monitoring : Bool?
  @[JSON::Field(key: "defenderScanArchiveFiles")]
  property defender_scan_archive_files : Bool?
  @[JSON::Field(key: "defenderScanDownloads")]
  property defender_scan_downloads : Bool?
  @[JSON::Field(key: "defenderScanIncomingMail")]
  property defender_scan_incoming_mail : Bool?
  @[JSON::Field(key: "defenderScanMappedNetworkDrivesDuringFullScan")]
  property defender_scan_mapped_network_drives_during_full_scan : Bool?
  @[JSON::Field(key: "defenderScanMaxCpu")]
  property defender_scan_max_cpu : Int32?
  @[JSON::Field(key: "defenderScanNetworkFiles")]
  property defender_scan_network_files : Bool?
  @[JSON::Field(key: "defenderScanRemovableDrivesDuringFullScan")]
  property defender_scan_removable_drives_during_full_scan : Bool?
  @[JSON::Field(key: "defenderScanScriptsLoadedInInternetExplorer")]
  property defender_scan_scripts_loaded_in_internet_explorer : Bool?
  @[JSON::Field(key: "defenderScanType")]
  property defender_scan_type : DefenderScanType?
  @[JSON::Field(key: "defenderScheduledQuickScanTime")]
  property defender_scheduled_quick_scan_time : String?
  @[JSON::Field(key: "defenderScheduledScanTime")]
  property defender_scheduled_scan_time : String?
  @[JSON::Field(key: "defenderSignatureUpdateIntervalInHours")]
  property defender_signature_update_interval_in_hours : Int32?
  @[JSON::Field(key: "defenderSystemScanSchedule")]
  property defender_system_scan_schedule : WeeklySchedule?
  @[JSON::Field(key: "developerUnlockSetting")]
  property developer_unlock_setting : StateManagementSetting?
  @[JSON::Field(key: "deviceManagementBlockFactoryResetOnMobile")]
  property device_management_block_factory_reset_on_mobile : Bool?
  @[JSON::Field(key: "deviceManagementBlockManualUnenroll")]
  property device_management_block_manual_unenroll : Bool?
  @[JSON::Field(key: "diagnosticsDataSubmissionMode")]
  property diagnostics_data_submission_mode : DiagnosticDataSubmissionMode?
  @[JSON::Field(key: "edgeAllowStartPagesModification")]
  property edge_allow_start_pages_modification : Bool?
  @[JSON::Field(key: "edgeBlockAccessToAboutFlags")]
  property edge_block_access_to_about_flags : Bool?
  @[JSON::Field(key: "edgeBlockAddressBarDropdown")]
  property edge_block_address_bar_dropdown : Bool?
  @[JSON::Field(key: "edgeBlockAutofill")]
  property edge_block_autofill : Bool?
  @[JSON::Field(key: "edgeBlockCompatibilityList")]
  property edge_block_compatibility_list : Bool?
  @[JSON::Field(key: "edgeBlockDeveloperTools")]
  property edge_block_developer_tools : Bool?
  @[JSON::Field(key: "edgeBlockExtensions")]
  property edge_block_extensions : Bool?
  @[JSON::Field(key: "edgeBlockInPrivateBrowsing")]
  property edge_block_in_private_browsing : Bool?
  @[JSON::Field(key: "edgeBlockJavaScript")]
  property edge_block_java_script : Bool?
  @[JSON::Field(key: "edgeBlockLiveTileDataCollection")]
  property edge_block_live_tile_data_collection : Bool?
  @[JSON::Field(key: "edgeBlockPasswordManager")]
  property edge_block_password_manager : Bool?
  @[JSON::Field(key: "edgeBlockPopups")]
  property edge_block_popups : Bool?
  @[JSON::Field(key: "edgeBlockSearchSuggestions")]
  property edge_block_search_suggestions : Bool?
  @[JSON::Field(key: "edgeBlockSendingDoNotTrackHeader")]
  property edge_block_sending_do_not_track_header : Bool?
  @[JSON::Field(key: "edgeBlockSendingIntranetTrafficToInternetExplorer")]
  property edge_block_sending_intranet_traffic_to_internet_explorer : Bool?
  @[JSON::Field(key: "edgeBlocked")]
  property edge_blocked : Bool?
  @[JSON::Field(key: "edgeClearBrowsingDataOnExit")]
  property edge_clear_browsing_data_on_exit : Bool?
  @[JSON::Field(key: "edgeCookiePolicy")]
  property edge_cookie_policy : EdgeCookiePolicy?
  @[JSON::Field(key: "edgeDisableFirstRunPage")]
  property edge_disable_first_run_page : Bool?
  @[JSON::Field(key: "edgeEnterpriseModeSiteListLocation")]
  property edge_enterprise_mode_site_list_location : String?
  @[JSON::Field(key: "edgeFirstRunUrl")]
  property edge_first_run_url : String?
  @[JSON::Field(key: "edgeHomepageUrls")]
  property edge_homepage_urls : Array(String)?
  @[JSON::Field(key: "edgeRequireSmartScreen")]
  property edge_require_smart_screen : Bool?
  @[JSON::Field(key: "edgeSearchEngine")]
  property edge_search_engine : EdgeSearchEngineBase?
  @[JSON::Field(key: "edgeSendIntranetTrafficToInternetExplorer")]
  property edge_send_intranet_traffic_to_internet_explorer : Bool?
  @[JSON::Field(key: "edgeSyncFavoritesWithInternetExplorer")]
  property edge_sync_favorites_with_internet_explorer : Bool?
  @[JSON::Field(key: "enterpriseCloudPrintDiscoveryEndPoint")]
  property enterprise_cloud_print_discovery_end_point : String?
  @[JSON::Field(key: "enterpriseCloudPrintDiscoveryMaxLimit")]
  property enterprise_cloud_print_discovery_max_limit : Int32?
  @[JSON::Field(key: "enterpriseCloudPrintMopriaDiscoveryResourceIdentifier")]
  property enterprise_cloud_print_mopria_discovery_resource_identifier : String?
  @[JSON::Field(key: "enterpriseCloudPrintResourceIdentifier")]
  property enterprise_cloud_print_resource_identifier : String?
  @[JSON::Field(key: "enterpriseCloudPrintOAuthAuthority")]
  property enterprise_cloud_printo_auth_authority : String?
  @[JSON::Field(key: "enterpriseCloudPrintOAuthClientIdentifier")]
  property enterprise_cloud_printo_auth_client_identifier : String?
  @[JSON::Field(key: "experienceBlockDeviceDiscovery")]
  property experience_block_device_discovery : Bool?
  @[JSON::Field(key: "experienceBlockErrorDialogWhenNoSIM")]
  property experience_block_error_dialog_when_no_sim : Bool?
  @[JSON::Field(key: "experienceBlockTaskSwitcher")]
  property experience_block_task_switcher : Bool?
  @[JSON::Field(key: "gameDvrBlocked")]
  property game_dvr_blocked : Bool?
  @[JSON::Field(key: "internetSharingBlocked")]
  property internet_sharing_blocked : Bool?
  @[JSON::Field(key: "locationServicesBlocked")]
  property location_services_blocked : Bool?
  @[JSON::Field(key: "lockScreenAllowTimeoutConfiguration")]
  property lock_screen_allow_timeout_configuration : Bool?
  @[JSON::Field(key: "lockScreenBlockActionCenterNotifications")]
  property lock_screen_block_action_center_notifications : Bool?
  @[JSON::Field(key: "lockScreenBlockCortana")]
  property lock_screen_block_cortana : Bool?
  @[JSON::Field(key: "lockScreenBlockToastNotifications")]
  property lock_screen_block_toast_notifications : Bool?
  @[JSON::Field(key: "lockScreenTimeoutInSeconds")]
  property lock_screen_timeout_in_seconds : Int32?
  @[JSON::Field(key: "logonBlockFastUserSwitching")]
  property logon_block_fast_user_switching : Bool?
  @[JSON::Field(key: "microsoftAccountBlockSettingsSync")]
  property microsoft_account_block_settings_sync : Bool?
  @[JSON::Field(key: "microsoftAccountBlocked")]
  property microsoft_account_blocked : Bool?
  @[JSON::Field(key: "networkProxyApplySettingsDeviceWide")]
  property network_proxy_apply_settings_device_wide : Bool?
  @[JSON::Field(key: "networkProxyAutomaticConfigurationUrl")]
  property network_proxy_automatic_configuration_url : String?
  @[JSON::Field(key: "networkProxyDisableAutoDetect")]
  property network_proxy_disable_auto_detect : Bool?
  @[JSON::Field(key: "networkProxyServer")]
  property network_proxy_server : Windows10NetworkProxyServer?
  @[JSON::Field(key: "nfcBlocked")]
  property nfc_blocked : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "oneDriveDisableFileSync")]
  property one_drive_disable_file_sync : Bool?
  @[JSON::Field(key: "passwordBlockSimple")]
  property password_block_simple : Bool?
  @[JSON::Field(key: "passwordExpirationDays")]
  property password_expiration_days : Int32?
  @[JSON::Field(key: "passwordMinimumCharacterSetCount")]
  property password_minimum_character_set_count : Int32?
  @[JSON::Field(key: "passwordMinimumLength")]
  property password_minimum_length : Int32?
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeScreenTimeout")]
  property password_minutes_of_inactivity_before_screen_timeout : Int32?
  @[JSON::Field(key: "passwordPreviousPasswordBlockCount")]
  property password_previous_password_block_count : Int32?
  @[JSON::Field(key: "passwordRequireWhenResumeFromIdleState")]
  property password_require_when_resume_from_idle_state : Bool?
  @[JSON::Field(key: "passwordRequired")]
  property password_required : Bool?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : RequiredPasswordType?
  @[JSON::Field(key: "passwordSignInFailureCountBeforeFactoryReset")]
  property password_sign_in_failure_count_before_factory_reset : Int32?
  @[JSON::Field(key: "personalizationDesktopImageUrl")]
  property personalization_desktop_image_url : String?
  @[JSON::Field(key: "personalizationLockScreenImageUrl")]
  property personalization_lock_screen_image_url : String?
  @[JSON::Field(key: "privacyAdvertisingId")]
  property privacy_advertising_id : StateManagementSetting?
  @[JSON::Field(key: "privacyAutoAcceptPairingAndConsentPrompts")]
  property privacy_auto_accept_pairing_and_consent_prompts : Bool?
  @[JSON::Field(key: "privacyBlockInputPersonalization")]
  property privacy_block_input_personalization : Bool?
  @[JSON::Field(key: "resetProtectionModeBlocked")]
  property reset_protection_mode_blocked : Bool?
  @[JSON::Field(key: "safeSearchFilter")]
  property safe_search_filter : SafeSearchFilterType?
  @[JSON::Field(key: "screenCaptureBlocked")]
  property screen_capture_blocked : Bool?
  @[JSON::Field(key: "searchBlockDiacritics")]
  property search_block_diacritics : Bool?
  @[JSON::Field(key: "searchDisableAutoLanguageDetection")]
  property search_disable_auto_language_detection : Bool?
  @[JSON::Field(key: "searchDisableIndexerBackoff")]
  property search_disable_indexer_backoff : Bool?
  @[JSON::Field(key: "searchDisableIndexingEncryptedItems")]
  property search_disable_indexing_encrypted_items : Bool?
  @[JSON::Field(key: "searchDisableIndexingRemovableDrive")]
  property search_disable_indexing_removable_drive : Bool?
  @[JSON::Field(key: "searchEnableAutomaticIndexSizeManangement")]
  property search_enable_automatic_index_size_manangement : Bool?
  @[JSON::Field(key: "searchEnableRemoteQueries")]
  property search_enable_remote_queries : Bool?
  @[JSON::Field(key: "settingsBlockAccountsPage")]
  property settings_block_accounts_page : Bool?
  @[JSON::Field(key: "settingsBlockAddProvisioningPackage")]
  property settings_block_add_provisioning_package : Bool?
  @[JSON::Field(key: "settingsBlockAppsPage")]
  property settings_block_apps_page : Bool?
  @[JSON::Field(key: "settingsBlockChangeLanguage")]
  property settings_block_change_language : Bool?
  @[JSON::Field(key: "settingsBlockChangePowerSleep")]
  property settings_block_change_power_sleep : Bool?
  @[JSON::Field(key: "settingsBlockChangeRegion")]
  property settings_block_change_region : Bool?
  @[JSON::Field(key: "settingsBlockChangeSystemTime")]
  property settings_block_change_system_time : Bool?
  @[JSON::Field(key: "settingsBlockDevicesPage")]
  property settings_block_devices_page : Bool?
  @[JSON::Field(key: "settingsBlockEaseOfAccessPage")]
  property settings_block_ease_of_access_page : Bool?
  @[JSON::Field(key: "settingsBlockEditDeviceName")]
  property settings_block_edit_device_name : Bool?
  @[JSON::Field(key: "settingsBlockGamingPage")]
  property settings_block_gaming_page : Bool?
  @[JSON::Field(key: "settingsBlockNetworkInternetPage")]
  property settings_block_network_internet_page : Bool?
  @[JSON::Field(key: "settingsBlockPersonalizationPage")]
  property settings_block_personalization_page : Bool?
  @[JSON::Field(key: "settingsBlockPrivacyPage")]
  property settings_block_privacy_page : Bool?
  @[JSON::Field(key: "settingsBlockRemoveProvisioningPackage")]
  property settings_block_remove_provisioning_package : Bool?
  @[JSON::Field(key: "settingsBlockSettingsApp")]
  property settings_block_settings_app : Bool?
  @[JSON::Field(key: "settingsBlockSystemPage")]
  property settings_block_system_page : Bool?
  @[JSON::Field(key: "settingsBlockTimeLanguagePage")]
  property settings_block_time_language_page : Bool?
  @[JSON::Field(key: "settingsBlockUpdateSecurityPage")]
  property settings_block_update_security_page : Bool?
  @[JSON::Field(key: "sharedUserAppDataAllowed")]
  property shared_user_app_data_allowed : Bool?
  @[JSON::Field(key: "smartScreenBlockPromptOverride")]
  property smart_screen_block_prompt_override : Bool?
  @[JSON::Field(key: "smartScreenBlockPromptOverrideForFiles")]
  property smart_screen_block_prompt_override_for_files : Bool?
  @[JSON::Field(key: "smartScreenEnableAppInstallControl")]
  property smart_screen_enable_app_install_control : Bool?
  @[JSON::Field(key: "startBlockUnpinningAppsFromTaskbar")]
  property start_block_unpinning_apps_from_taskbar : Bool?
  @[JSON::Field(key: "startMenuAppListVisibility")]
  property start_menu_app_list_visibility : WindowsStartMenuAppListVisibilityType?
  @[JSON::Field(key: "startMenuHideChangeAccountSettings")]
  property start_menu_hide_change_account_settings : Bool?
  @[JSON::Field(key: "startMenuHideFrequentlyUsedApps")]
  property start_menu_hide_frequently_used_apps : Bool?
  @[JSON::Field(key: "startMenuHideHibernate")]
  property start_menu_hide_hibernate : Bool?
  @[JSON::Field(key: "startMenuHideLock")]
  property start_menu_hide_lock : Bool?
  @[JSON::Field(key: "startMenuHidePowerButton")]
  property start_menu_hide_power_button : Bool?
  @[JSON::Field(key: "startMenuHideRecentJumpLists")]
  property start_menu_hide_recent_jump_lists : Bool?
  @[JSON::Field(key: "startMenuHideRecentlyAddedApps")]
  property start_menu_hide_recently_added_apps : Bool?
  @[JSON::Field(key: "startMenuHideRestartOptions")]
  property start_menu_hide_restart_options : Bool?
  @[JSON::Field(key: "startMenuHideShutDown")]
  property start_menu_hide_shut_down : Bool?
  @[JSON::Field(key: "startMenuHideSignOut")]
  property start_menu_hide_sign_out : Bool?
  @[JSON::Field(key: "startMenuHideSleep")]
  property start_menu_hide_sleep : Bool?
  @[JSON::Field(key: "startMenuHideSwitchAccount")]
  property start_menu_hide_switch_account : Bool?
  @[JSON::Field(key: "startMenuHideUserTile")]
  property start_menu_hide_user_tile : Bool?
  @[JSON::Field(key: "startMenuLayoutEdgeAssetsXml")]
  property start_menu_layout_edge_assets_xml : Bytes?
  @[JSON::Field(key: "startMenuLayoutXml")]
  property start_menu_layout_xml : Bytes?
  @[JSON::Field(key: "startMenuMode")]
  property start_menu_mode : WindowsStartMenuModeType?
  @[JSON::Field(key: "startMenuPinnedFolderDocuments")]
  property start_menu_pinned_folder_documents : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderDownloads")]
  property start_menu_pinned_folder_downloads : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderFileExplorer")]
  property start_menu_pinned_folder_file_explorer : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderHomeGroup")]
  property start_menu_pinned_folder_home_group : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderMusic")]
  property start_menu_pinned_folder_music : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderNetwork")]
  property start_menu_pinned_folder_network : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderPersonalFolder")]
  property start_menu_pinned_folder_personal_folder : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderPictures")]
  property start_menu_pinned_folder_pictures : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderSettings")]
  property start_menu_pinned_folder_settings : VisibilitySetting?
  @[JSON::Field(key: "startMenuPinnedFolderVideos")]
  property start_menu_pinned_folder_videos : VisibilitySetting?
  @[JSON::Field(key: "storageBlockRemovableStorage")]
  property storage_block_removable_storage : Bool?
  @[JSON::Field(key: "storageRequireMobileDeviceEncryption")]
  property storage_require_mobile_device_encryption : Bool?
  @[JSON::Field(key: "storageRestrictAppDataToSystemVolume")]
  property storage_restrict_app_data_to_system_volume : Bool?
  @[JSON::Field(key: "storageRestrictAppInstallToSystemVolume")]
  property storage_restrict_app_install_to_system_volume : Bool?
  @[JSON::Field(key: "tenantLockdownRequireNetworkDuringOutOfBoxExperience")]
  property tenant_lockdown_require_network_during_out_of_box_experience : Bool?
  @[JSON::Field(key: "usbBlocked")]
  property usb_blocked : Bool?
  @[JSON::Field(key: "voiceRecordingBlocked")]
  property voice_recording_blocked : Bool?
  @[JSON::Field(key: "webRtcBlockLocalhostIpAddress")]
  property web_rtc_block_localhost_ip_address : Bool?
  @[JSON::Field(key: "wiFiBlockAutomaticConnectHotspots")]
  property wi_fi_block_automatic_connect_hotspots : Bool?
  @[JSON::Field(key: "wiFiBlockManualConfiguration")]
  property wi_fi_block_manual_configuration : Bool?
  @[JSON::Field(key: "wiFiBlocked")]
  property wi_fi_blocked : Bool?
  @[JSON::Field(key: "wiFiScanInterval")]
  property wi_fi_scan_interval : Int32?
  @[JSON::Field(key: "windowsSpotlightBlockConsumerSpecificFeatures")]
  property windows_spotlight_block_consumer_specific_features : Bool?
  @[JSON::Field(key: "windowsSpotlightBlockOnActionCenter")]
  property windows_spotlight_block_on_action_center : Bool?
  @[JSON::Field(key: "windowsSpotlightBlockTailoredExperiences")]
  property windows_spotlight_block_tailored_experiences : Bool?
  @[JSON::Field(key: "windowsSpotlightBlockThirdPartyNotifications")]
  property windows_spotlight_block_third_party_notifications : Bool?
  @[JSON::Field(key: "windowsSpotlightBlockWelcomeExperience")]
  property windows_spotlight_block_welcome_experience : Bool?
  @[JSON::Field(key: "windowsSpotlightBlockWindowsTips")]
  property windows_spotlight_block_windows_tips : Bool?
  @[JSON::Field(key: "windowsSpotlightBlocked")]
  property windows_spotlight_blocked : Bool?
  @[JSON::Field(key: "windowsSpotlightConfigureOnLockScreen")]
  property windows_spotlight_configure_on_lock_screen : WindowsSpotlightEnablementSettings?
  @[JSON::Field(key: "windowsStoreBlockAutoUpdate")]
  property windows_store_block_auto_update : Bool?
  @[JSON::Field(key: "windowsStoreBlocked")]
  property windows_store_blocked : Bool?
  @[JSON::Field(key: "windowsStoreEnablePrivateStoreOnly")]
  property windows_store_enable_private_store_only : Bool?
  @[JSON::Field(key: "wirelessDisplayBlockProjectionToThisDevice")]
  property wireless_display_block_projection_to_this_device : Bool?
  @[JSON::Field(key: "wirelessDisplayBlockUserInputFromReceiver")]
  property wireless_display_block_user_input_from_receiver : Bool?
  @[JSON::Field(key: "wirelessDisplayRequirePinForPairing")]
  property wireless_display_require_pin_for_pairing : Bool?
end
