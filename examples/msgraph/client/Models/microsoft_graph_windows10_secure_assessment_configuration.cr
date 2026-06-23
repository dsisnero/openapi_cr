require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10SecureAssessmentConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "allowPrinting")]
  property allow_printing : Bool?
  @[JSON::Field(key: "allowScreenCapture")]
  property allow_screen_capture : Bool?
  @[JSON::Field(key: "allowTextSuggestion")]
  property allow_text_suggestion : Bool?
  @[JSON::Field(key: "configurationAccount")]
  property configuration_account : String?
  @[JSON::Field(key: "launchUri")]
  property launch_uri : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
