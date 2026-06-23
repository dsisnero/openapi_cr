require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAdminConsentRequestPolicy < Entity
  include Serde::Auto

  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "notifyReviewers")]
  property notify_reviewers : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "remindersEnabled")]
  property reminders_enabled : Bool?
  @[JSON::Field(key: "requestDurationInDays")]
  property request_duration_in_days : Int32?
  property reviewers : AccessReviewReviewerScope?
  property version : Int32?
end
