require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSwapShiftsChangeRequest < OfferShiftRequest
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recipientShiftId")]
  property recipient_shift_id : String?
end
