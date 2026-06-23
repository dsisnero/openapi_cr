require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSizeRange
  include Serde::Auto

  @[JSON::Field(key: "maximumSize")]
  property maximum_size : Int32?
  @[JSON::Field(key: "minimumSize")]
  property minimum_size : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
