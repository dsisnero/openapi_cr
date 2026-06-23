require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDirectoryObjectPartnerReference < DirectoryObject
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalPartnerTenantId")]
  property external_partner_tenant_id : String?
  @[JSON::Field(key: "objectType")]
  property object_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
