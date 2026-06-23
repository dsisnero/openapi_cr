require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAvailabilityItem
  include Serde::Auto

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "serviceId")]
  property service_id : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : DateTimeTimeZone?
  property status : BookingsAvailabilityStatus?
end
