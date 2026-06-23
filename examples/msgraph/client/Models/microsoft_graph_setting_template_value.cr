require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSettingTemplateValue
  include Serde::Auto

  @[JSON::Field(key: "defaultValue")]
  property default_value : String?
  property description : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
end
