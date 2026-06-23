require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTabUpdatedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tabId")]
  property tab_id : String?
end
