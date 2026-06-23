require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisionChannelEmailResult
  include Serde::Auto

  property email : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
