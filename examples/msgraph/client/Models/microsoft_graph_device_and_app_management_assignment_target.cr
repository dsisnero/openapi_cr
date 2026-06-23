require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceAndAppManagementAssignmentTarget
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.allDevicesAssignmentTarget: microsoft.graph.allDevicesAssignmentTarget, #microsoft.graph.allLicensedUsersAssignmentTarget: microsoft.graph.allLicensedUsersAssignmentTarget, #microsoft.graph.configurationManagerCollectionAssignmentTarget: microsoft.graph.configurationManagerCollectionAssignmentTarget, #microsoft.graph.exclusionGroupAssignmentTarget: microsoft.graph.exclusionGroupAssignmentTarget, #microsoft.graph.groupAssignmentTarget: microsoft.graph.groupAssignmentTarget}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
