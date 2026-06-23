require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceAppManagement < Entity
  include Serde::Auto

  @[JSON::Field(key: "androidManagedAppProtections")]
  property android_managed_app_protections : Array(JSON::Any)?
  @[JSON::Field(key: "defaultManagedAppProtections")]
  property default_managed_app_protections : Array(JSON::Any)?
  @[JSON::Field(key: "iosManagedAppProtections")]
  property ios_managed_app_protections : Array(JSON::Any)?
  @[JSON::Field(key: "isEnabledForMicrosoftStoreForBusiness")]
  property is_enabled_for_microsoft_store_for_business : Bool?
  @[JSON::Field(key: "managedAppPolicies")]
  property managed_app_policies : Array(JSON::Any)?
  @[JSON::Field(key: "managedAppRegistrations")]
  property managed_app_registrations : Array(JSON::Any)?
  @[JSON::Field(key: "managedAppStatuses")]
  property managed_app_statuses : Array(JSON::Any)?
  @[JSON::Field(key: "managedEBooks")]
  property managede_books : Array(JSON::Any)?
  @[JSON::Field(key: "mdmWindowsInformationProtectionPolicies")]
  property mdm_windows_information_protection_policies : Array(JSON::Any)?
  @[JSON::Field(key: "microsoftStoreForBusinessLanguage")]
  property microsoft_store_for_business_language : String?
  @[JSON::Field(key: "microsoftStoreForBusinessLastCompletedApplicationSyncTime")]
  property microsoft_store_for_business_last_completed_application_sync_time : String?
  @[JSON::Field(key: "microsoftStoreForBusinessLastSuccessfulSyncDateTime")]
  property microsoft_store_for_business_last_successful_sync_date_time : String?
  @[JSON::Field(key: "mobileAppCategories")]
  property mobile_app_categories : Array(JSON::Any)?
  @[JSON::Field(key: "mobileAppConfigurations")]
  property mobile_app_configurations : Array(JSON::Any)?
  @[JSON::Field(key: "mobileApps")]
  property mobile_apps : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "targetedManagedAppConfigurations")]
  property targeted_managed_app_configurations : Array(JSON::Any)?
  @[JSON::Field(key: "vppTokens")]
  property vpp_tokens : Array(JSON::Any)?
  @[JSON::Field(key: "windowsInformationProtectionPolicies")]
  property windows_information_protection_policies : Array(JSON::Any)?
end
