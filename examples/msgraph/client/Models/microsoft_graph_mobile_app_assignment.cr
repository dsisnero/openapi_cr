require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileAppAssignment < Entity
  include Serde::Auto

  property intent : InstallIntent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property settings : MobileAppAssignmentSettings?
  property target : DeviceAndAppManagementAssignmentTarget?
end
