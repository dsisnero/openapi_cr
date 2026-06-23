require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOAuth2PermissionGrant < Entity
  include Serde::Auto

  @[JSON::Field(key: "clientId")]
  property client_id : String?
  @[JSON::Field(key: "consentType")]
  property consent_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "principalId")]
  property principal_id : String?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
  property scope : String?
end
