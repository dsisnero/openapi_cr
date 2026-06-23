require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsDefenderAdvancedThreatProtectionConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "allowSampleSharing")]
  property allow_sample_sharing : Bool?
  @[JSON::Field(key: "enableExpeditedTelemetryReporting")]
  property enable_expedited_telemetry_reporting : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
