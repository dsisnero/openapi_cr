require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedPermissionClassification < Entity
  include Serde::Auto

  property classification : PermissionClassificationType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "permissionId")]
  property permission_id : String?
  @[JSON::Field(key: "permissionName")]
  property permission_name : String?
end
