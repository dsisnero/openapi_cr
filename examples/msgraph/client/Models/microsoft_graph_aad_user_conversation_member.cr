require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAadUserConversationMember < ConversationMember
  include Serde::Auto

  property email : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  property user : User?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
