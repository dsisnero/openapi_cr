require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMeetingParticipantInfo
  include Serde::Auto

  property identity : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property role : OnlineMeetingRole?
  property upn : String?
end
