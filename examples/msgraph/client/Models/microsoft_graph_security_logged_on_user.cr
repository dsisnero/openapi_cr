require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityLoggedOnUser
  include Serde::Auto

  @[JSON::Field(key: "accountName")]
  property account_name : String?
  @[JSON::Field(key: "domainName")]
  property domain_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
