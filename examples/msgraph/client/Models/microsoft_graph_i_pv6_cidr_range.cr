require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIPv6CidrRange < IpRange
  include Serde::Auto

  @[JSON::Field(key: "cidrAddress")]
  property cidr_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
