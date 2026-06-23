require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConfigurationManagerCollectionAssignmentTarget < DeviceAndAppManagementAssignmentTarget
  include Serde::Auto

  @[JSON::Field(key: "collectionId")]
  property collection_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
