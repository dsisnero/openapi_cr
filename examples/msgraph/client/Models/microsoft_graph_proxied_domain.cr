require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProxiedDomain
  include Serde::Auto

  @[JSON::Field(key: "ipAddressOrFQDN")]
  property ip_address_or_fqdn : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property proxy : String?
end
