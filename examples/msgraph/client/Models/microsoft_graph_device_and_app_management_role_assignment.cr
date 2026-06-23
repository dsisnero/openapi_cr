require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceAndAppManagementRoleAssignment < RoleAssignment
  include Serde::Auto

  property members : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
