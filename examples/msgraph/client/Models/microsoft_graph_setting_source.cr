require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSettingSource
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sourceType")]
  property source_type : SettingSourceType?
end
