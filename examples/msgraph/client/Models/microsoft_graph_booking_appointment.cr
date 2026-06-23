require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphBookingAppointment < Entity
  include Serde::Auto

  @[JSON::Field(key: "additionalInformation")]
  property additional_information : String?
  @[JSON::Field(key: "anonymousJoinWebUrl")]
  property anonymous_join_web_url : String?
  @[JSON::Field(key: "customerTimeZone")]
  property customer_time_zone : String?
  property customers : Array(JSON::Any)?
  property duration : String?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "filledAttendeesCount")]
  property filled_attendees_count : Int32?
  @[JSON::Field(key: "isLocationOnline")]
  property is_location_online : Bool?
  @[JSON::Field(key: "joinWebUrl")]
  property join_web_url : String?
  @[JSON::Field(key: "maximumAttendeesCount")]
  property maximum_attendees_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "optOutOfCustomerEmail")]
  property opt_out_of_customer_email : Bool?
  @[JSON::Field(key: "postBuffer")]
  property post_buffer : String?
  @[JSON::Field(key: "preBuffer")]
  property pre_buffer : String?
  property price : ReferenceNumeric?
  @[JSON::Field(key: "priceType")]
  property price_type : BookingPriceType?
  property reminders : BookingReminder?
  @[JSON::Field(key: "selfServiceAppointmentId")]
  property self_service_appointment_id : String?
  @[JSON::Field(key: "serviceId")]
  property service_id : String?
  @[JSON::Field(key: "serviceLocation")]
  property service_location : Location?
  @[JSON::Field(key: "serviceName")]
  property service_name : String?
  @[JSON::Field(key: "serviceNotes")]
  property service_notes : String?
  @[JSON::Field(key: "smsNotificationsEnabled")]
  property sms_notifications_enabled : Bool?
  @[JSON::Field(key: "staffMemberIds")]
  property staff_member_ids : Array(String)?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : DateTimeTimeZone?
end
