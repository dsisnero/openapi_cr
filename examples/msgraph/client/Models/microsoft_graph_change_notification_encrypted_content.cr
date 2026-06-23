require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChangeNotificationEncryptedContent
  include Serde::Auto

  property data : String?
  @[JSON::Field(key: "dataKey")]
  property data_key : String?
  @[JSON::Field(key: "dataSignature")]
  property data_signature : String?
  @[JSON::Field(key: "encryptionCertificateId")]
  property encryption_certificate_id : String?
  @[JSON::Field(key: "encryptionCertificateThumbprint")]
  property encryption_certificate_thumbprint : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
