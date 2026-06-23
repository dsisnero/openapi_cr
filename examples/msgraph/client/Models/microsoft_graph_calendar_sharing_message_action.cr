require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCalendarSharingMessageAction
  include Serde::Auto

  property action : CalendarSharingAction?
  @[JSON::Field(key: "actionType")]
  property action_type : CalendarSharingActionType?
  property importance : CalendarSharingActionImportance?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
