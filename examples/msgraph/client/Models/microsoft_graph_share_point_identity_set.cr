require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharePointIdentitySet < IdentitySet
  include Serde::Auto

  property group : Identity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "siteGroup")]
  property site_group : SharePointIdentity?
  @[JSON::Field(key: "siteUser")]
  property site_user : SharePointIdentity?
end
