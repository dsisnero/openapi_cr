require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsParticipantEndpoint < Endpoint
  include Serde::Auto

  property feedback : UserFeedback?
  property identity : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
