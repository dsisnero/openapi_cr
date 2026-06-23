require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisioningStatusInfo
  include Serde::Auto

  @[JSON::Field(key: "errorInformation")]
  property error_information : ProvisioningErrorInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : ProvisioningResult?
end
