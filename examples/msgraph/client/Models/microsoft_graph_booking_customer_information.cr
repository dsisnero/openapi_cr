require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingCustomerInformation < BookingCustomerInformationBase
  include Serde::Auto

  @[JSON::Field(key: "customQuestionAnswers")]
  property custom_question_answers : BookingQuestionAnswer?
  @[JSON::Field(key: "customerId")]
  property customer_id : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  property location : Location?
  property name : String?
  property notes : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property phone : String?
  @[JSON::Field(key: "timeZone")]
  property time_zone : String?
end
