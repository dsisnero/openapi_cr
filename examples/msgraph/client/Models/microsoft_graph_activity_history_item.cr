require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphActivityHistoryItem < Entity
  include Serde::Auto

  @[JSON::Field(key: "activeDurationSeconds")]
  property active_duration_seconds : Int32?
  property activity : UserActivity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "lastActiveDateTime")]
  property last_active_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startedDateTime")]
  property started_date_time : String?
  property status : Status?
  @[JSON::Field(key: "userTimezone")]
  property user_timezone : String?
end
