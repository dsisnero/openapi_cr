require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphJoinMeetingIdSettings
  include Serde::Auto

  @[JSON::Field(key: "isPasscodeRequired")]
  property is_passcode_required : Bool?
  @[JSON::Field(key: "joinMeetingId")]
  property join_meeting_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property passcode : String?
end
