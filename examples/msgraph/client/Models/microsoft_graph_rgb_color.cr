require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRgbColor
  include Serde::Auto

  property b : Int32?
  property g : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property r : Int32?
end
