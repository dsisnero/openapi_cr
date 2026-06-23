require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharePointIdentity < Identity
  include Serde::Auto

  @[JSON::Field(key: "loginName")]
  property login_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
