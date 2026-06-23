require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityUserAccount
  include Serde::Auto

  @[JSON::Field(key: "accountName")]
  property account_name : String?
  @[JSON::Field(key: "azureAdUserId")]
  property azure_ad_user_id : String?
  @[JSON::Field(key: "domainName")]
  property domain_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
  @[JSON::Field(key: "userSid")]
  property user_sid : String?
end
