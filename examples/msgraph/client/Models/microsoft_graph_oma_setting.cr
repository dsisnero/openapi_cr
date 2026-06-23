require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOmaSetting
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.omaSettingBase64: microsoft.graph.omaSettingBase64, #microsoft.graph.omaSettingBoolean: microsoft.graph.omaSettingBoolean, #microsoft.graph.omaSettingDateTime: microsoft.graph.omaSettingDateTime, #microsoft.graph.omaSettingFloatingPoint: microsoft.graph.omaSettingFloatingPoint, #microsoft.graph.omaSettingInteger: microsoft.graph.omaSettingInteger, #microsoft.graph.omaSettingString: microsoft.graph.omaSettingString, #microsoft.graph.omaSettingStringXml: microsoft.graph.omaSettingStringXml}

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "omaUri")]
  property oma_uri : String?
end
