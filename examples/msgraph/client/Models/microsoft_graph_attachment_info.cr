require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttachmentInfo
  include Serde::Auto

  @[JSON::Field(key: "attachmentType")]
  property attachment_type : AttachmentType?
  @[JSON::Field(key: "contentType")]
  property content_type : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
end
