require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDateTimeTimeZone
  include Serde::Auto

  @[JSON::Field(key: "dateTime")]
  property date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "timeZone")]
  property time_zone : String?
end
