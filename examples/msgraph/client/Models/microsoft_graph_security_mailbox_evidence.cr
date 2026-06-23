require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityMailboxEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "primaryAddress")]
  property primary_address : String?
  @[JSON::Field(key: "userAccount")]
  property user_account : UserAccount?
end
