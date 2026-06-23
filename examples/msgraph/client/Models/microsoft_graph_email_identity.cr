require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEmailIdentity < Identity
  include Serde::Auto

  property email : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
