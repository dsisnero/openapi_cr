require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDateTimeColumn
  include Serde::Auto

  @[JSON::Field(key: "displayAs")]
  property display_as : String?
  property format : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
