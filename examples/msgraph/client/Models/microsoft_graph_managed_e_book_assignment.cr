require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedEBookAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "installIntent")]
  property install_intent : InstallIntent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property target : DeviceAndAppManagementAssignmentTarget?
end
