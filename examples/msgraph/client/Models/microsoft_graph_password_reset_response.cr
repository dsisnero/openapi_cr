require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPasswordResetResponse
  include Serde::Auto

  @[JSON::Field(key: "newPassword")]
  property new_password : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
