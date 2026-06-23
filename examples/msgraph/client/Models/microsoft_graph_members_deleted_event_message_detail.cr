require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMembersDeletedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  property initiator : IdentitySet?
  property members : TeamworkUserIdentity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
