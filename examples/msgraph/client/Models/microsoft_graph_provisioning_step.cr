require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisioningStep
  include Serde::Auto

  property description : String?
  property details : DetailsInfo?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "provisioningStepType")]
  property provisioning_step_type : ProvisioningStepType?
  property status : ProvisioningResult?
end
