require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTaskFileAttachment < AttachmentBase
  include Serde::Auto

  @[JSON::Field(key: "contentBytes")]
  property content_bytes : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
