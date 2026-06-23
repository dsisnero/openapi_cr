require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserFlowLanguageConfiguration < Entity
  include Serde::Auto

  @[JSON::Field(key: "defaultPages")]
  property default_pages : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "overridesPages")]
  property overrides_pages : Array(JSON::Any)?
end
