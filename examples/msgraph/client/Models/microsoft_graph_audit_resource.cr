require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuditResource
  include Serde::Auto

  @[JSON::Field(key: "auditResourceType")]
  property audit_resource_type : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "modifiedProperties")]
  property modified_properties : AuditProperty?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
end
