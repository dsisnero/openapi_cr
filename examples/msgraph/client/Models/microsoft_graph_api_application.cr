require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApiApplication
  include Serde::Auto

  @[JSON::Field(key: "acceptMappedClaims")]
  property accept_mapped_claims : Bool?
  @[JSON::Field(key: "knownClientApplications")]
  property known_client_applications : Array(String)?
  @[JSON::Field(key: "oauth2PermissionScopes")]
  property oauth2_permission_scopes : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "preAuthorizedApplications")]
  property pre_authorized_applications : PreAuthorizedApplication?
  @[JSON::Field(key: "requestedAccessTokenVersion")]
  property requested_access_token_version : Int32?
end
