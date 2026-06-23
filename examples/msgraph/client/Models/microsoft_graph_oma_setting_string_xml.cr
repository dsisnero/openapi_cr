require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOmaSettingStringXml < OmaSetting
  include Serde::Auto

  @[JSON::Field(key: "fileName")]
  property file_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : Bytes?
end
