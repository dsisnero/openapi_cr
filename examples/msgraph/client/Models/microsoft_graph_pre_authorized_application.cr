require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPreAuthorizedApplication
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "delegatedPermissionIds")]
  property delegated_permission_ids : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
