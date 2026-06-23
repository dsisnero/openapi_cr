require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsUniversalAppXContainedApp < MobileContainedApp
  include Serde::Auto

  @[JSON::Field(key: "appUserModelId")]
  property app_user_model_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
