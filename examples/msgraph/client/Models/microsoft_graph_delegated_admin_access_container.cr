require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminAccessContainer
  include Serde::Auto

  @[JSON::Field(key: "accessContainerId")]
  property access_container_id : String?
  @[JSON::Field(key: "accessContainerType")]
  property access_container_type : DelegatedAdminAccessContainerType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
