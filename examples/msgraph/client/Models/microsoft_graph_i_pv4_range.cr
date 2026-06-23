require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIPv4Range < IpRange
  include Serde::Auto

  @[JSON::Field(key: "lowerAddress")]
  property lower_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "upperAddress")]
  property upper_address : String?
end
