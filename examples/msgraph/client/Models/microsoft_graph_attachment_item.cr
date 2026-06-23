require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttachmentItem
  include Serde::Auto

  @[JSON::Field(key: "attachmentType")]
  property attachment_type : AttachmentType?
  @[JSON::Field(key: "contentId")]
  property content_id : String?
  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "isInline")]
  property is_inline : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
end
