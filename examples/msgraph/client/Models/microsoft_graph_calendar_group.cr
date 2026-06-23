require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCalendarGroup < Entity
  include Serde::Auto

  property calendars : Array(JSON::Any)?
  @[JSON::Field(key: "changeKey")]
  property change_key : String?
  @[JSON::Field(key: "classId")]
  property class_id : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
