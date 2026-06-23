require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphParticipantInfo
  include Serde::Auto

  @[JSON::Field(key: "countryCode")]
  property country_code : String?
  @[JSON::Field(key: "endpointType")]
  property endpoint_type : EndpointType?
  property identity : IdentitySet?
  @[JSON::Field(key: "languageId")]
  property language_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "participantId")]
  property participant_id : String?
  property region : String?
end
