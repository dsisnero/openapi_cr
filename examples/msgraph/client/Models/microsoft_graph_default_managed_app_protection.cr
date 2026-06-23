require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDefaultManagedAppProtection < ManagedAppProtection
  include Serde::Auto

  @[JSON::Field(key: "appDataEncryptionType")]
  property app_data_encryption_type : ManagedAppDataEncryptionType?
  property apps : Array(JSON::Any)?
  @[JSON::Field(key: "customSettings")]
  property custom_settings : Array(JSON::Any)?
  @[JSON::Field(key: "deployedAppCount")]
  property deployed_app_count : Int32?
  @[JSON::Field(key: "deploymentSummary")]
  property deployment_summary : ManagedAppPolicyDeploymentSummary?
  @[JSON::Field(key: "disableAppEncryptionIfDeviceEncryptionIsEnabled")]
  property disable_app_encryption_if_device_encryption_is_enabled : Bool?
  @[JSON::Field(key: "encryptAppData")]
  property encrypt_app_data : Bool?
  @[JSON::Field(key: "faceIdBlocked")]
  property face_id_blocked : Bool?
  @[JSON::Field(key: "minimumRequiredPatchVersion")]
  property minimum_required_patch_version : String?
  @[JSON::Field(key: "minimumRequiredSdkVersion")]
  property minimum_required_sdk_version : String?
  @[JSON::Field(key: "minimumWarningPatchVersion")]
  property minimum_warning_patch_version : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "screenCaptureBlocked")]
  property screen_capture_blocked : Bool?
end
