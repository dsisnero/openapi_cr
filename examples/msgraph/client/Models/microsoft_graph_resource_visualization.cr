require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourceVisualization
  include Serde::Auto

  @[JSON::Field(key: "containerDisplayName")]
  property container_display_name : String?
  @[JSON::Field(key: "containerType")]
  property container_type : String?
  @[JSON::Field(key: "containerWebUrl")]
  property container_web_url : String?
  @[JSON::Field(key: "mediaType")]
  property media_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "previewImageUrl")]
  property preview_image_url : String?
  @[JSON::Field(key: "previewText")]
  property preview_text : String?
  property title : String?
  property type : String?
end
