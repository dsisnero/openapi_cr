require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnlineMeetingInfo
  include Serde::Auto

  @[JSON::Field(key: "conferenceId")]
  property conference_id : String?
  @[JSON::Field(key: "joinUrl")]
  property join_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property phones : Phone?
  @[JSON::Field(key: "quickDial")]
  property quick_dial : String?
  @[JSON::Field(key: "tollFreeNumbers")]
  property toll_free_numbers : Array(String)?
  @[JSON::Field(key: "tollNumber")]
  property toll_number : String?
end
