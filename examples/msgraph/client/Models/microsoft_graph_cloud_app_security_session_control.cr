require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCloudAppSecuritySessionControl < ConditionalAccessSessionControl
  include Serde::Auto

  @[JSON::Field(key: "cloudAppSecurityType")]
  property cloud_app_security_type : CloudAppSecuritySessionControlType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
