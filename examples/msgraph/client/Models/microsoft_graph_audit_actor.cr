require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuditActor
  include Serde::Auto

  @[JSON::Field(key: "applicationDisplayName")]
  property application_display_name : String?
  @[JSON::Field(key: "applicationId")]
  property application_id : String?
  @[JSON::Field(key: "auditActorType")]
  property audit_actor_type : String?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "servicePrincipalName")]
  property service_principal_name : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userPermissions")]
  property user_permissions : Array(String)?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
