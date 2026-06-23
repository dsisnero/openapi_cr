require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserScopeTeamsAppInstallation < TeamsAppInstallation
  include Serde::Auto

  property chat : Chat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
