require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFileAttachment < Attachment
  include Serde::Auto

  @[JSON::Field(key: "contentBytes")]
  property content_bytes : Bytes?
  @[JSON::Field(key: "contentId")]
  property content_id : String?
  @[JSON::Field(key: "contentLocation")]
  property content_location : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
