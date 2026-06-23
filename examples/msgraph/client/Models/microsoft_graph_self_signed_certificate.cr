require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSelfSignedCertificate
  include Serde::Auto

  @[JSON::Field(key: "customKeyIdentifier")]
  property custom_key_identifier : Bytes?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  property key : Bytes?
  @[JSON::Field(key: "keyId")]
  property key_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property thumbprint : String?
  property type : String?
  property usage : String?
end
