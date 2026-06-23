require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingBusiness < Entity
  include Serde::Auto

  property address : PhysicalAddress?
  property appointments : Array(JSON::Any)?
  @[JSON::Field(key: "businessHours")]
  property business_hours : BookingWorkHours?
  @[JSON::Field(key: "businessType")]
  property business_type : String?
  @[JSON::Field(key: "calendarView")]
  property calendar_view : Array(JSON::Any)?
  @[JSON::Field(key: "customQuestions")]
  property custom_questions : Array(JSON::Any)?
  property customers : Array(JSON::Any)?
  @[JSON::Field(key: "defaultCurrencyIso")]
  property default_currency_iso : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property email : String?
  @[JSON::Field(key: "isPublished")]
  property is_published : Bool?
  @[JSON::Field(key: "languageTag")]
  property language_tag : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property phone : String?
  @[JSON::Field(key: "publicUrl")]
  property public_url : String?
  @[JSON::Field(key: "schedulingPolicy")]
  property scheduling_policy : BookingSchedulingPolicy?
  property services : Array(JSON::Any)?
  @[JSON::Field(key: "staffMembers")]
  property staff_members : Array(JSON::Any)?
  @[JSON::Field(key: "webSiteUrl")]
  property web_site_url : String?
end
