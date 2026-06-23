require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityOcrSettings
  include Serde::Auto

  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "maxImageSize")]
  property max_image_size : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property timeout : String?
end
