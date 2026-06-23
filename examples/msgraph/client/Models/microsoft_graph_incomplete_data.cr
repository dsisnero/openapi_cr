require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIncompleteData
  include Serde::Auto

  @[JSON::Field(key: "missingDataBeforeDateTime")]
  property missing_data_before_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "wasThrottled")]
  property was_throttled : Bool?
end
