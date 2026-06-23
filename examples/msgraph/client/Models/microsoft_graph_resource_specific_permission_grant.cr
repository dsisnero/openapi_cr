require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourceSpecificPermissionGrant < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "clientAppId")]
  property client_app_id : String?
  @[JSON::Field(key: "clientId")]
  property client_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property permission : String?
  @[JSON::Field(key: "permissionType")]
  property permission_type : String?
  @[JSON::Field(key: "resourceAppId")]
  property resource_app_id : String?
end
