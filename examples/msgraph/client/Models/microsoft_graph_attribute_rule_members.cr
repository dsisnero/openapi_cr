require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttributeRuleMembers < SubjectSet
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "membershipRule")]
  property membership_rule : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
