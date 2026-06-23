require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFile
  include Serde::Auto

  property hashes : Hashes?
  @[JSON::Field(key: "mimeType")]
  property mime_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "processingMetadata")]
  property processing_metadata : Bool?
end
