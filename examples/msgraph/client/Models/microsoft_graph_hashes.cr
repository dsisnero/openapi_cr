require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphHashes
  include Serde::Auto

  @[JSON::Field(key: "crc32Hash")]
  property crc32_hash : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "quickXorHash")]
  property quick_xor_hash : String?
  @[JSON::Field(key: "sha1Hash")]
  property sha1_hash : String?
  @[JSON::Field(key: "sha256Hash")]
  property sha256_hash : String?
end
