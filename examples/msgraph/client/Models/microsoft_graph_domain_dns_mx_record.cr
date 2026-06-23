require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomainDnsMxRecord < DomainDnsRecord
  include Serde::Auto

  @[JSON::Field(key: "mailExchange")]
  property mail_exchange : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property preference : Int32?
end
