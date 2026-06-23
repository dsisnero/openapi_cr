require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFileEncryptionInfo
  include Serde::Auto

  @[JSON::Field(key: "encryptionKey")]
  property encryption_key : Bytes?
  @[JSON::Field(key: "fileDigest")]
  property file_digest : Bytes?
  @[JSON::Field(key: "fileDigestAlgorithm")]
  property file_digest_algorithm : String?
  @[JSON::Field(key: "initializationVector")]
  property initialization_vector : Bytes?
  property mac : Bytes?
  @[JSON::Field(key: "macKey")]
  property mac_key : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "profileIdentifier")]
  property profile_identifier : String?
end
