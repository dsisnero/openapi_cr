require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBundle
  include Serde::Auto

  property album : Album?
  @[JSON::Field(key: "childCount")]
  property child_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
