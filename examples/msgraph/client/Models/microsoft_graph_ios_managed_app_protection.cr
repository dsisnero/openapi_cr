require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosManagedAppProtection < TargetedManagedAppProtection
  include Serde::Auto

  @[JSON::Field(key: "appDataEncryptionType")]
  property app_data_encryption_type : ManagedAppDataEncryptionType?
  property apps : Array(JSON::Any)?
  @[JSON::Field(key: "customBrowserProtocol")]
  property custom_browser_protocol : String?
  @[JSON::Field(key: "deployedAppCount")]
  property deployed_app_count : Int32?
  @[JSON::Field(key: "deploymentSummary")]
  property deployment_summary : ManagedAppPolicyDeploymentSummary?
  @[JSON::Field(key: "faceIdBlocked")]
  property face_id_blocked : Bool?
  @[JSON::Field(key: "minimumRequiredSdkVersion")]
  property minimum_required_sdk_version : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
