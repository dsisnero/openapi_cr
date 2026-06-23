require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLocaleInfo
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property locale : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
