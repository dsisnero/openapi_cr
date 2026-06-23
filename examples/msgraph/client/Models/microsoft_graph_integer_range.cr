require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIntegerRange
  include Serde::Auto

  @[JSON::Field(key: "end")]
  property end_escaped : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property start : Int32?
end
