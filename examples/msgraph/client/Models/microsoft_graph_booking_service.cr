require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphBookingService < Entity
  include Serde::Auto

  @[JSON::Field(key: "additionalInformation")]
  property additional_information : String?
  @[JSON::Field(key: "customQuestions")]
  property custom_questions : BookingQuestionAssignment?
  @[JSON::Field(key: "defaultDuration")]
  property default_duration : String?
  @[JSON::Field(key: "defaultLocation")]
  property default_location : Location?
  @[JSON::Field(key: "defaultPrice")]
  property default_price : ReferenceNumeric?
  @[JSON::Field(key: "defaultPriceType")]
  property default_price_type : BookingPriceType?
  @[JSON::Field(key: "defaultReminders")]
  property default_reminders : BookingReminder?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isAnonymousJoinEnabled")]
  property is_anonymous_join_enabled : Bool?
  @[JSON::Field(key: "isHiddenFromCustomers")]
  property is_hidden_from_customers : Bool?
  @[JSON::Field(key: "isLocationOnline")]
  property is_location_online : Bool?
  @[JSON::Field(key: "languageTag")]
  property language_tag : String?
  @[JSON::Field(key: "maximumAttendeesCount")]
  property maximum_attendees_count : Int32?
  property notes : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "postBuffer")]
  property post_buffer : String?
  @[JSON::Field(key: "preBuffer")]
  property pre_buffer : String?
  @[JSON::Field(key: "schedulingPolicy")]
  property scheduling_policy : BookingSchedulingPolicy?
  @[JSON::Field(key: "smsNotificationsEnabled")]
  property sms_notifications_enabled : Bool?
  @[JSON::Field(key: "staffMemberIds")]
  property staff_member_ids : Array(String)?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
