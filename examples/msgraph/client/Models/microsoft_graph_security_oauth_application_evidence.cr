require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityOauthApplicationEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "objectId")]
  property object_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property publisher : String?
end
