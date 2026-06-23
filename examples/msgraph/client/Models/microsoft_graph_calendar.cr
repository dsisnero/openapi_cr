require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCalendar < Entity
  include Serde::Auto

  @[JSON::Field(key: "allowedOnlineMeetingProviders")]
  property allowed_online_meeting_providers : OnlineMeetingProviderType?
  @[JSON::Field(key: "calendarPermissions")]
  property calendar_permissions : Array(JSON::Any)?
  @[JSON::Field(key: "calendarView")]
  property calendar_view : Array(JSON::Any)?
  @[JSON::Field(key: "canEdit")]
  property can_edit : Bool?
  @[JSON::Field(key: "canShare")]
  property can_share : Bool?
  @[JSON::Field(key: "canViewPrivateItems")]
  property can_view_private_items : Bool?
  @[JSON::Field(key: "changeKey")]
  property change_key : String?
  property color : CalendarColor?
  @[JSON::Field(key: "defaultOnlineMeetingProvider")]
  property default_online_meeting_provider : OnlineMeetingProviderType?
  property events : Array(JSON::Any)?
  @[JSON::Field(key: "hexColor")]
  property hex_color : String?
  @[JSON::Field(key: "isDefaultCalendar")]
  property is_default_calendar : Bool?
  @[JSON::Field(key: "isRemovable")]
  property is_removable : Bool?
  @[JSON::Field(key: "isTallyingResponses")]
  property is_tallying_responses : Bool?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : EmailAddress?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
end
