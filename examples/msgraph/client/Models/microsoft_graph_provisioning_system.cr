require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisioningSystem < Identity
  include Serde::Auto

  property details : DetailsInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
