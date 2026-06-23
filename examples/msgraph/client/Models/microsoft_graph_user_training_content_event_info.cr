require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphUserTrainingContentEventInfo
  include Serde::Auto

  property browser : String?
  @[JSON::Field(key: "contentDateTime")]
  property content_date_time : String?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osPlatformDeviceDetails")]
  property os_platform_device_details : String?
  @[JSON::Field(key: "potentialScoreImpact")]
  property potential_score_impact : ReferenceNumeric?
end
