require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessagePolicyViolationPolicyTip
  include Serde::Auto

  @[JSON::Field(key: "complianceUrl")]
  property compliance_url : String?
  @[JSON::Field(key: "generalText")]
  property general_text : String?
  @[JSON::Field(key: "matchedConditionDescriptions")]
  property matched_condition_descriptions : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
