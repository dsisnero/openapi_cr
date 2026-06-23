require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomainDnsRecord < Entity
  include Serde::Auto

  @[JSON::Field(key: "isOptional")]
  property is_optional : Bool?
  property label : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recordType")]
  property record_type : String?
  @[JSON::Field(key: "supportedService")]
  property supported_service : String?
  property ttl : Int32?
end
