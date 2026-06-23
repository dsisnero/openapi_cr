require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuditActivityInitiator
  include Serde::Auto

  property app : AppIdentity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property user : UserIdentity?
end
