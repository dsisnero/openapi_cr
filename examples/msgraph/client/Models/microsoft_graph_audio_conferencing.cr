require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAudioConferencing
  include Serde::Auto

  @[JSON::Field(key: "conferenceId")]
  property conference_id : String?
  @[JSON::Field(key: "dialinUrl")]
  property dialin_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tollFreeNumber")]
  property toll_free_number : String?
  @[JSON::Field(key: "tollFreeNumbers")]
  property toll_free_numbers : Array(String)?
  @[JSON::Field(key: "tollNumber")]
  property toll_number : String?
  @[JSON::Field(key: "tollNumbers")]
  property toll_numbers : Array(String)?
end
