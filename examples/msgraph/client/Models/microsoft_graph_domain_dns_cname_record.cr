require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomainDnsCnameRecord < DomainDnsRecord
  include Serde::Auto

  @[JSON::Field(key: "canonicalName")]
  property canonical_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
