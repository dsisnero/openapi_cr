require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessagePolicyViolation
  include Serde::Auto

  @[JSON::Field(key: "dlpAction")]
  property dlp_action : ChatMessagePolicyViolationDlpActionTypes?
  @[JSON::Field(key: "justificationText")]
  property justification_text : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "policyTip")]
  property policy_tip : ChatMessagePolicyViolationPolicyTip?
  @[JSON::Field(key: "userAction")]
  property user_action : ChatMessagePolicyViolationUserActionTypes?
  @[JSON::Field(key: "verdictDetails")]
  property verdict_details : ChatMessagePolicyViolationVerdictDetailsTypes?
end
