require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCalendarSharingMessage < Message
  include Serde::Auto

  @[JSON::Field(key: "canAccept")]
  property can_accept : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sharingMessageAction")]
  property sharing_message_action : CalendarSharingMessageAction?
  @[JSON::Field(key: "sharingMessageActions")]
  property sharing_message_actions : CalendarSharingMessageAction?
  @[JSON::Field(key: "suggestedCalendarName")]
  property suggested_calendar_name : String?
end
