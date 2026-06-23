require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsUpdateForBusinessConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "allowWindows11Upgrade")]
  property allow_windows11_upgrade : Bool?
  @[JSON::Field(key: "autoRestartNotificationDismissal")]
  property auto_restart_notification_dismissal : AutoRestartNotificationDismissalMethod?
  @[JSON::Field(key: "automaticUpdateMode")]
  property automatic_update_mode : AutomaticUpdateMode?
  @[JSON::Field(key: "businessReadyUpdatesOnly")]
  property business_ready_updates_only : WindowsUpdateType?
  @[JSON::Field(key: "deadlineForFeatureUpdatesInDays")]
  property deadline_for_feature_updates_in_days : Int32?
  @[JSON::Field(key: "deadlineForQualityUpdatesInDays")]
  property deadline_for_quality_updates_in_days : Int32?
  @[JSON::Field(key: "deadlineGracePeriodInDays")]
  property deadline_grace_period_in_days : Int32?
  @[JSON::Field(key: "deliveryOptimizationMode")]
  property delivery_optimization_mode : WindowsDeliveryOptimizationMode?
  @[JSON::Field(key: "driversExcluded")]
  property drivers_excluded : Bool?
  @[JSON::Field(key: "engagedRestartDeadlineInDays")]
  property engaged_restart_deadline_in_days : Int32?
  @[JSON::Field(key: "engagedRestartSnoozeScheduleInDays")]
  property engaged_restart_snooze_schedule_in_days : Int32?
  @[JSON::Field(key: "engagedRestartTransitionScheduleInDays")]
  property engaged_restart_transition_schedule_in_days : Int32?
  @[JSON::Field(key: "featureUpdatesDeferralPeriodInDays")]
  property feature_updates_deferral_period_in_days : Int32?
  @[JSON::Field(key: "featureUpdatesPauseExpiryDateTime")]
  property feature_updates_pause_expiry_date_time : String?
  @[JSON::Field(key: "featureUpdatesPauseStartDate")]
  property feature_updates_pause_start_date : String?
  @[JSON::Field(key: "featureUpdatesPaused")]
  property feature_updates_paused : Bool?
  @[JSON::Field(key: "featureUpdatesRollbackStartDateTime")]
  property feature_updates_rollback_start_date_time : String?
  @[JSON::Field(key: "featureUpdatesRollbackWindowInDays")]
  property feature_updates_rollback_window_in_days : Int32?
  @[JSON::Field(key: "featureUpdatesWillBeRolledBack")]
  property feature_updates_will_be_rolled_back : Bool?
  @[JSON::Field(key: "installationSchedule")]
  property installation_schedule : WindowsUpdateInstallScheduleType?
  @[JSON::Field(key: "microsoftUpdateServiceAllowed")]
  property microsoft_update_service_allowed : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "postponeRebootUntilAfterDeadline")]
  property postpone_reboot_until_after_deadline : Bool?
  @[JSON::Field(key: "prereleaseFeatures")]
  property prerelease_features : PrereleaseFeatures?
  @[JSON::Field(key: "qualityUpdatesDeferralPeriodInDays")]
  property quality_updates_deferral_period_in_days : Int32?
  @[JSON::Field(key: "qualityUpdatesPauseExpiryDateTime")]
  property quality_updates_pause_expiry_date_time : String?
  @[JSON::Field(key: "qualityUpdatesPauseStartDate")]
  property quality_updates_pause_start_date : String?
  @[JSON::Field(key: "qualityUpdatesPaused")]
  property quality_updates_paused : Bool?
  @[JSON::Field(key: "qualityUpdatesRollbackStartDateTime")]
  property quality_updates_rollback_start_date_time : String?
  @[JSON::Field(key: "qualityUpdatesWillBeRolledBack")]
  property quality_updates_will_be_rolled_back : Bool?
  @[JSON::Field(key: "scheduleImminentRestartWarningInMinutes")]
  property schedule_imminent_restart_warning_in_minutes : Int32?
  @[JSON::Field(key: "scheduleRestartWarningInHours")]
  property schedule_restart_warning_in_hours : Int32?
  @[JSON::Field(key: "skipChecksBeforeRestart")]
  property skip_checks_before_restart : Bool?
  @[JSON::Field(key: "updateNotificationLevel")]
  property update_notification_level : WindowsUpdateNotificationDisplayOption?
  @[JSON::Field(key: "updateWeeks")]
  property update_weeks : WindowsUpdateForBusinessUpdateWeeks?
  @[JSON::Field(key: "userPauseAccess")]
  property user_pause_access : Enablement?
  @[JSON::Field(key: "userWindowsUpdateScanAccess")]
  property user_windows_update_scan_access : Enablement?
end
