require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityFileDetails
  include Serde::Auto

  @[JSON::Field(key: "fileName")]
  property file_name : String?
  @[JSON::Field(key: "filePath")]
  property file_path : String?
  @[JSON::Field(key: "filePublisher")]
  property file_publisher : String?
  @[JSON::Field(key: "fileSize")]
  property file_size : Int32?
  property issuer : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property sha1 : String?
  property sha256 : String?
  property signer : String?
end
