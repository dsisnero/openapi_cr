require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingCustomer < BookingCustomerBase
  include Serde::Auto

  property addresses : PhysicalAddress?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property phones : Phone?
end
