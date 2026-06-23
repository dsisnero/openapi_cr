require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFileHash
  include Serde::Auto

  @[JSON::Field(key: "hashType")]
  property hash_type : FileHashType?
  @[JSON::Field(key: "hashValue")]
  property hash_value : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
