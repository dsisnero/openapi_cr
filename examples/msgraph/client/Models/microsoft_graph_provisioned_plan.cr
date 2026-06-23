require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisionedPlan
  include Serde::Auto

  @[JSON::Field(key: "capabilityStatus")]
  property capability_status : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "provisioningStatus")]
  property provisioning_status : String?
  property service : String?
end
