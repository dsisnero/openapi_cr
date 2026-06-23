require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceEnrollmentLimitConfiguration < DeviceEnrollmentConfiguration
  include Serde::Auto

  property limit : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
