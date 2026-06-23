require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharePointOneDriveOptions
  include Serde::Auto

  @[JSON::Field(key: "includeContent")]
  property include_content : SearchContent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
