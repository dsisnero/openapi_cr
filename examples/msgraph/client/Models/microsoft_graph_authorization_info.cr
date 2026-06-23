require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthorizationInfo
  include Serde::Auto

  @[JSON::Field(key: "certificateUserIds")]
  property certificate_user_ids : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
