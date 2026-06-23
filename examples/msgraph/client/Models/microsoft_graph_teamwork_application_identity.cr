require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkApplicationIdentity < Identity
  include Serde::Auto

  @[JSON::Field(key: "applicationIdentityType")]
  property application_identity_type : TeamworkApplicationIdentityType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
