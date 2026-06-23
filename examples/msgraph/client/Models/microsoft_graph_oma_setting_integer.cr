require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOmaSettingInteger < OmaSetting
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : Int32?
end
