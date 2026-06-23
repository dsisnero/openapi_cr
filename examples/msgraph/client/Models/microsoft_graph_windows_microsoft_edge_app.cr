require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsMicrosoftEdgeApp < MobileApp
  include Serde::Auto

  property channel : MicrosoftEdgeChannel?
  @[JSON::Field(key: "displayLanguageLocale")]
  property display_language_locale : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
