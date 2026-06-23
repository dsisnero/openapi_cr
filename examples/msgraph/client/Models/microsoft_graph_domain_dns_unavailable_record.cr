require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomainDnsUnavailableRecord < DomainDnsRecord
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
