require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIpNamedLocation < NamedLocation
  include Serde::Auto

  @[JSON::Field(key: "ipRanges")]
  property ip_ranges : Array(JSON::Any)?
  @[JSON::Field(key: "isTrusted")]
  property is_trusted : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
