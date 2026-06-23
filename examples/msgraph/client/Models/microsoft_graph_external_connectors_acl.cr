require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsAcl
  include Serde::Auto

  @[JSON::Field(key: "accessType")]
  property access_type : AccessType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : AclType?
  property value : String?
end
