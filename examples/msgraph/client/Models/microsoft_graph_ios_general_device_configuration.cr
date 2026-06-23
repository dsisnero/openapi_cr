require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosGeneralDeviceConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "accountBlockModification")]
  property account_block_modification : Bool?
  @[JSON::Field(key: "activationLockAllowWhenSupervised")]
  property activation_lock_allow_when_supervised : Bool?
  @[JSON::Field(key: "airDropBlocked")]
  property air_drop_blocked : Bool?
  @[JSON::Field(key: "airDropForceUnmanagedDropTarget")]
  property air_drop_force_unmanaged_drop_target : Bool?
  @[JSON::Field(key: "airPlayForcePairingPasswordForOutgoingRequests")]
  property air_play_force_pairing_password_for_outgoing_requests : Bool?
  @[JSON::Field(key: "appStoreBlockAutomaticDownloads")]
  property app_store_block_automatic_downloads : Bool?
  @[JSON::Field(key: "appStoreBlockInAppPurchases")]
  property app_store_block_in_app_purchases : Bool?
  @[JSON::Field(key: "appStoreBlocked")]
  property app_store_blocked : Bool?
  @[JSON::Field(key: "appStoreBlockUIAppInstallation")]
  property app_store_blockui_app_installation : Bool?
  @[JSON::Field(key: "appStoreRequirePassword")]
  property app_store_require_password : Bool?
  @[JSON::Field(key: "appleNewsBlocked")]
  property apple_news_blocked : Bool?
  @[JSON::Field(key: "appleWatchBlockPairing")]
  property apple_watch_block_pairing : Bool?
  @[JSON::Field(key: "appleWatchForceWristDetection")]
  property apple_watch_force_wrist_detection : Bool?
  @[JSON::Field(key: "appsSingleAppModeList")]
  property apps_single_app_mode_list : AppListItem?
  @[JSON::Field(key: "appsVisibilityList")]
  property apps_visibility_list : AppListItem?
  @[JSON::Field(key: "appsVisibilityListType")]
  property apps_visibility_list_type : AppListType?
  @[JSON::Field(key: "bluetoothBlockModification")]
  property bluetooth_block_modification : Bool?
  @[JSON::Field(key: "cameraBlocked")]
  property camera_blocked : Bool?
  @[JSON::Field(key: "cellularBlockDataRoaming")]
  property cellular_block_data_roaming : Bool?
  @[JSON::Field(key: "cellularBlockGlobalBackgroundFetchWhileRoaming")]
  property cellular_block_global_background_fetch_while_roaming : Bool?
  @[JSON::Field(key: "cellularBlockPerAppDataModification")]
  property cellular_block_per_app_data_modification : Bool?
  @[JSON::Field(key: "cellularBlockPersonalHotspot")]
  property cellular_block_personal_hotspot : Bool?
  @[JSON::Field(key: "cellularBlockVoiceRoaming")]
  property cellular_block_voice_roaming : Bool?
  @[JSON::Field(key: "certificatesBlockUntrustedTlsCertificates")]
  property certificates_block_untrusted_tls_certificates : Bool?
  @[JSON::Field(key: "classroomAppBlockRemoteScreenObservation")]
  property classroom_app_block_remote_screen_observation : Bool?
  @[JSON::Field(key: "classroomAppForceUnpromptedScreenObservation")]
  property classroom_app_force_unprompted_screen_observation : Bool?
  @[JSON::Field(key: "compliantAppListType")]
  property compliant_app_list_type : AppListType?
  @[JSON::Field(key: "compliantAppsList")]
  property compliant_apps_list : AppListItem?
  @[JSON::Field(key: "configurationProfileBlockChanges")]
  property configuration_profile_block_changes : Bool?
  @[JSON::Field(key: "definitionLookupBlocked")]
  property definition_lookup_blocked : Bool?
  @[JSON::Field(key: "deviceBlockEnableRestrictions")]
  property device_block_enable_restrictions : Bool?
  @[JSON::Field(key: "deviceBlockEraseContentAndSettings")]
  property device_block_erase_content_and_settings : Bool?
  @[JSON::Field(key: "deviceBlockNameModification")]
  property device_block_name_modification : Bool?
  @[JSON::Field(key: "diagnosticDataBlockSubmission")]
  property diagnostic_data_block_submission : Bool?
  @[JSON::Field(key: "diagnosticDataBlockSubmissionModification")]
  property diagnostic_data_block_submission_modification : Bool?
  @[JSON::Field(key: "documentsBlockManagedDocumentsInUnmanagedApps")]
  property documents_block_managed_documents_in_unmanaged_apps : Bool?
  @[JSON::Field(key: "documentsBlockUnmanagedDocumentsInManagedApps")]
  property documents_block_unmanaged_documents_in_managed_apps : Bool?
  @[JSON::Field(key: "emailInDomainSuffixes")]
  property email_in_domain_suffixes : Array(String)?
  @[JSON::Field(key: "enterpriseAppBlockTrust")]
  property enterprise_app_block_trust : Bool?
  @[JSON::Field(key: "enterpriseAppBlockTrustModification")]
  property enterprise_app_block_trust_modification : Bool?
  @[JSON::Field(key: "faceTimeBlocked")]
  property face_time_blocked : Bool?
  @[JSON::Field(key: "findMyFriendsBlocked")]
  property find_my_friends_blocked : Bool?
  @[JSON::Field(key: "gameCenterBlocked")]
  property game_center_blocked : Bool?
  @[JSON::Field(key: "gamingBlockGameCenterFriends")]
  property gaming_block_game_center_friends : Bool?
  @[JSON::Field(key: "gamingBlockMultiplayer")]
  property gaming_block_multiplayer : Bool?
  @[JSON::Field(key: "hostPairingBlocked")]
  property host_pairing_blocked : Bool?
  @[JSON::Field(key: "iBooksStoreBlockErotica")]
  property i_books_store_block_erotica : Bool?
  @[JSON::Field(key: "iBooksStoreBlocked")]
  property i_books_store_blocked : Bool?
  @[JSON::Field(key: "iCloudBlockActivityContinuation")]
  property i_cloud_block_activity_continuation : Bool?
  @[JSON::Field(key: "iCloudBlockBackup")]
  property i_cloud_block_backup : Bool?
  @[JSON::Field(key: "iCloudBlockDocumentSync")]
  property i_cloud_block_document_sync : Bool?
  @[JSON::Field(key: "iCloudBlockManagedAppsSync")]
  property i_cloud_block_managed_apps_sync : Bool?
  @[JSON::Field(key: "iCloudBlockPhotoLibrary")]
  property i_cloud_block_photo_library : Bool?
  @[JSON::Field(key: "iCloudBlockPhotoStreamSync")]
  property i_cloud_block_photo_stream_sync : Bool?
  @[JSON::Field(key: "iCloudBlockSharedPhotoStream")]
  property i_cloud_block_shared_photo_stream : Bool?
  @[JSON::Field(key: "iCloudRequireEncryptedBackup")]
  property i_cloud_require_encrypted_backup : Bool?
  @[JSON::Field(key: "iTunesBlockExplicitContent")]
  property i_tunes_block_explicit_content : Bool?
  @[JSON::Field(key: "iTunesBlockMusicService")]
  property i_tunes_block_music_service : Bool?
  @[JSON::Field(key: "iTunesBlockRadio")]
  property i_tunes_block_radio : Bool?
  @[JSON::Field(key: "keyboardBlockAutoCorrect")]
  property keyboard_block_auto_correct : Bool?
  @[JSON::Field(key: "keyboardBlockDictation")]
  property keyboard_block_dictation : Bool?
  @[JSON::Field(key: "keyboardBlockPredictive")]
  property keyboard_block_predictive : Bool?
  @[JSON::Field(key: "keyboardBlockShortcuts")]
  property keyboard_block_shortcuts : Bool?
  @[JSON::Field(key: "keyboardBlockSpellCheck")]
  property keyboard_block_spell_check : Bool?
  @[JSON::Field(key: "kioskModeAllowAssistiveSpeak")]
  property kiosk_mode_allow_assistive_speak : Bool?
  @[JSON::Field(key: "kioskModeAllowAssistiveTouchSettings")]
  property kiosk_mode_allow_assistive_touch_settings : Bool?
  @[JSON::Field(key: "kioskModeAllowAutoLock")]
  property kiosk_mode_allow_auto_lock : Bool?
  @[JSON::Field(key: "kioskModeAllowColorInversionSettings")]
  property kiosk_mode_allow_color_inversion_settings : Bool?
  @[JSON::Field(key: "kioskModeAllowRingerSwitch")]
  property kiosk_mode_allow_ringer_switch : Bool?
  @[JSON::Field(key: "kioskModeAllowScreenRotation")]
  property kiosk_mode_allow_screen_rotation : Bool?
  @[JSON::Field(key: "kioskModeAllowSleepButton")]
  property kiosk_mode_allow_sleep_button : Bool?
  @[JSON::Field(key: "kioskModeAllowTouchscreen")]
  property kiosk_mode_allow_touchscreen : Bool?
  @[JSON::Field(key: "kioskModeAllowVoiceOverSettings")]
  property kiosk_mode_allow_voice_over_settings : Bool?
  @[JSON::Field(key: "kioskModeAllowVolumeButtons")]
  property kiosk_mode_allow_volume_buttons : Bool?
  @[JSON::Field(key: "kioskModeAllowZoomSettings")]
  property kiosk_mode_allow_zoom_settings : Bool?
  @[JSON::Field(key: "kioskModeAppStoreUrl")]
  property kiosk_mode_app_store_url : String?
  @[JSON::Field(key: "kioskModeBuiltInAppId")]
  property kiosk_mode_built_in_app_id : String?
  @[JSON::Field(key: "kioskModeManagedAppId")]
  property kiosk_mode_managed_app_id : String?
  @[JSON::Field(key: "kioskModeRequireAssistiveTouch")]
  property kiosk_mode_require_assistive_touch : Bool?
  @[JSON::Field(key: "kioskModeRequireColorInversion")]
  property kiosk_mode_require_color_inversion : Bool?
  @[JSON::Field(key: "kioskModeRequireMonoAudio")]
  property kiosk_mode_require_mono_audio : Bool?
  @[JSON::Field(key: "kioskModeRequireVoiceOver")]
  property kiosk_mode_require_voice_over : Bool?
  @[JSON::Field(key: "kioskModeRequireZoom")]
  property kiosk_mode_require_zoom : Bool?
  @[JSON::Field(key: "lockScreenBlockControlCenter")]
  property lock_screen_block_control_center : Bool?
  @[JSON::Field(key: "lockScreenBlockNotificationView")]
  property lock_screen_block_notification_view : Bool?
  @[JSON::Field(key: "lockScreenBlockPassbook")]
  property lock_screen_block_passbook : Bool?
  @[JSON::Field(key: "lockScreenBlockTodayView")]
  property lock_screen_block_today_view : Bool?
  @[JSON::Field(key: "mediaContentRatingApps")]
  property media_content_rating_apps : RatingAppsType?
  @[JSON::Field(key: "mediaContentRatingAustralia")]
  property media_content_rating_australia : MediaContentRatingAustralia?
  @[JSON::Field(key: "mediaContentRatingCanada")]
  property media_content_rating_canada : MediaContentRatingCanada?
  @[JSON::Field(key: "mediaContentRatingFrance")]
  property media_content_rating_france : MediaContentRatingFrance?
  @[JSON::Field(key: "mediaContentRatingGermany")]
  property media_content_rating_germany : MediaContentRatingGermany?
  @[JSON::Field(key: "mediaContentRatingIreland")]
  property media_content_rating_ireland : MediaContentRatingIreland?
  @[JSON::Field(key: "mediaContentRatingJapan")]
  property media_content_rating_japan : MediaContentRatingJapan?
  @[JSON::Field(key: "mediaContentRatingNewZealand")]
  property media_content_rating_new_zealand : MediaContentRatingNewZealand?
  @[JSON::Field(key: "mediaContentRatingUnitedKingdom")]
  property media_content_rating_united_kingdom : MediaContentRatingUnitedKingdom?
  @[JSON::Field(key: "mediaContentRatingUnitedStates")]
  property media_content_rating_united_states : MediaContentRatingUnitedStates?
  @[JSON::Field(key: "messagesBlocked")]
  property messages_blocked : Bool?
  @[JSON::Field(key: "networkUsageRules")]
  property network_usage_rules : IosNetworkUsageRule?
  @[JSON::Field(key: "notificationsBlockSettingsModification")]
  property notifications_block_settings_modification : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passcodeBlockFingerprintModification")]
  property passcode_block_fingerprint_modification : Bool?
  @[JSON::Field(key: "passcodeBlockFingerprintUnlock")]
  property passcode_block_fingerprint_unlock : Bool?
  @[JSON::Field(key: "passcodeBlockModification")]
  property passcode_block_modification : Bool?
  @[JSON::Field(key: "passcodeBlockSimple")]
  property passcode_block_simple : Bool?
  @[JSON::Field(key: "passcodeExpirationDays")]
  property passcode_expiration_days : Int32?
  @[JSON::Field(key: "passcodeMinimumCharacterSetCount")]
  property passcode_minimum_character_set_count : Int32?
  @[JSON::Field(key: "passcodeMinimumLength")]
  property passcode_minimum_length : Int32?
  @[JSON::Field(key: "passcodeMinutesOfInactivityBeforeLock")]
  property passcode_minutes_of_inactivity_before_lock : Int32?
  @[JSON::Field(key: "passcodeMinutesOfInactivityBeforeScreenTimeout")]
  property passcode_minutes_of_inactivity_before_screen_timeout : Int32?
  @[JSON::Field(key: "passcodePreviousPasscodeBlockCount")]
  property passcode_previous_passcode_block_count : Int32?
  @[JSON::Field(key: "passcodeRequired")]
  property passcode_required : Bool?
  @[JSON::Field(key: "passcodeRequiredType")]
  property passcode_required_type : RequiredPasswordType?
  @[JSON::Field(key: "passcodeSignInFailureCountBeforeWipe")]
  property passcode_sign_in_failure_count_before_wipe : Int32?
  @[JSON::Field(key: "podcastsBlocked")]
  property podcasts_blocked : Bool?
  @[JSON::Field(key: "safariBlockAutofill")]
  property safari_block_autofill : Bool?
  @[JSON::Field(key: "safariBlockJavaScript")]
  property safari_block_java_script : Bool?
  @[JSON::Field(key: "safariBlockPopups")]
  property safari_block_popups : Bool?
  @[JSON::Field(key: "safariBlocked")]
  property safari_blocked : Bool?
  @[JSON::Field(key: "safariCookieSettings")]
  property safari_cookie_settings : WebBrowserCookieSettings?
  @[JSON::Field(key: "safariManagedDomains")]
  property safari_managed_domains : Array(String)?
  @[JSON::Field(key: "safariPasswordAutoFillDomains")]
  property safari_password_auto_fill_domains : Array(String)?
  @[JSON::Field(key: "safariRequireFraudWarning")]
  property safari_require_fraud_warning : Bool?
  @[JSON::Field(key: "screenCaptureBlocked")]
  property screen_capture_blocked : Bool?
  @[JSON::Field(key: "siriBlockUserGeneratedContent")]
  property siri_block_user_generated_content : Bool?
  @[JSON::Field(key: "siriBlocked")]
  property siri_blocked : Bool?
  @[JSON::Field(key: "siriBlockedWhenLocked")]
  property siri_blocked_when_locked : Bool?
  @[JSON::Field(key: "siriRequireProfanityFilter")]
  property siri_require_profanity_filter : Bool?
  @[JSON::Field(key: "spotlightBlockInternetResults")]
  property spotlight_block_internet_results : Bool?
  @[JSON::Field(key: "voiceDialingBlocked")]
  property voice_dialing_blocked : Bool?
  @[JSON::Field(key: "wallpaperBlockModification")]
  property wallpaper_block_modification : Bool?
  @[JSON::Field(key: "wiFiConnectOnlyToConfiguredNetworks")]
  property wi_fi_connect_only_to_configured_networks : Bool?
end
