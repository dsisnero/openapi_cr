require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphStaffAvailabilityItem
  include Serde::Auto

  @[JSON::Field(key: "availabilityItems")]
  property availability_items : AvailabilityItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "staffId")]
  property staff_id : String?
end
