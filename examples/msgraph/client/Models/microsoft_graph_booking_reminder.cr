require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingReminder
  include Serde::Auto

  property message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property offset : String?
  property recipients : BookingReminderRecipients?
end
