require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnmuteParticipantOperation < CommsOperation
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
