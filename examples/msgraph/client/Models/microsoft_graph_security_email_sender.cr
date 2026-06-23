require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEmailSender
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "domainName")]
  property domain_name : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
