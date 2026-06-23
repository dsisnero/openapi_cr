require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExpirationPattern
  include Serde::Auto

  property duration : String?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : ExpirationPatternType?
end
