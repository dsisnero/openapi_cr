require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenotePagePreview
  include Serde::Auto

  property links : OnenotePagePreviewLinks?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "previewText")]
  property preview_text : String?
end
