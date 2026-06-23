require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSolutionsRoot
  include Serde::Auto

  @[JSON::Field(key: "bookingBusinesses")]
  property booking_businesses : Array(JSON::Any)?
  @[JSON::Field(key: "bookingCurrencies")]
  property booking_currencies : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
