require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttendeeBase < Recipient
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : AttendeeType?
end
