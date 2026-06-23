require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCloudAppSecurityState
  include Serde::Auto

  @[JSON::Field(key: "destinationServiceIp")]
  property destination_service_ip : String?
  @[JSON::Field(key: "destinationServiceName")]
  property destination_service_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "riskScore")]
  property risk_score : String?
end
