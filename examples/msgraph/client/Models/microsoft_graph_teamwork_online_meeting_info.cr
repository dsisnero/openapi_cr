require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkOnlineMeetingInfo
  include Serde::Auto

  @[JSON::Field(key: "calendarEventId")]
  property calendar_event_id : String?
  @[JSON::Field(key: "joinWebUrl")]
  property join_web_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property organizer : TeamworkUserIdentity?
end
