require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphScheduleItem
  include Serde::Auto

  @[JSON::Field(key: "end")]
  property end_escaped : DateTimeTimeZone?
  @[JSON::Field(key: "isPrivate")]
  property is_private : Bool?
  property location : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property start : DateTimeTimeZone?
  property status : FreeBusyStatus?
  property subject : String?
end
