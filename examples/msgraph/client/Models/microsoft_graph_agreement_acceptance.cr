require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAgreementAcceptance < Entity
  include Serde::Auto

  @[JSON::Field(key: "agreementFileId")]
  property agreement_file_id : String?
  @[JSON::Field(key: "agreementId")]
  property agreement_id : String?
  @[JSON::Field(key: "deviceDisplayName")]
  property device_display_name : String?
  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "deviceOSType")]
  property deviceos_type : String?
  @[JSON::Field(key: "deviceOSVersion")]
  property deviceos_version : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recordedDateTime")]
  property recorded_date_time : String?
  property state : AgreementAcceptanceState?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userEmail")]
  property user_email : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
