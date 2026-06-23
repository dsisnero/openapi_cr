require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessagePolicyViolationDlpActionTypes
  include Serde::Auto

end
