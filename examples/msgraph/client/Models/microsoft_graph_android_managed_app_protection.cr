require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAndroidManagedAppProtection < TargetedManagedAppProtection
  include Serde::Auto

  property apps : Array(JSON::Any)?
  @[JSON::Field(key: "customBrowserDisplayName")]
  property custom_browser_display_name : String?
  @[JSON::Field(key: "customBrowserPackageId")]
  property custom_browser_package_id : String?
  @[JSON::Field(key: "deployedAppCount")]
  property deployed_app_count : Int32?
  @[JSON::Field(key: "deploymentSummary")]
  property deployment_summary : ManagedAppPolicyDeploymentSummary?
  @[JSON::Field(key: "disableAppEncryptionIfDeviceEncryptionIsEnabled")]
  property disable_app_encryption_if_device_encryption_is_enabled : Bool?
  @[JSON::Field(key: "encryptAppData")]
  property encrypt_app_data : Bool?
  @[JSON::Field(key: "minimumRequiredPatchVersion")]
  property minimum_required_patch_version : String?
  @[JSON::Field(key: "minimumWarningPatchVersion")]
  property minimum_warning_patch_version : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "screenCaptureBlocked")]
  property screen_capture_blocked : Bool?
end
