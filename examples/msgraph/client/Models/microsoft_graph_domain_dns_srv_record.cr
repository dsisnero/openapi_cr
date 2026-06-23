require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomainDnsSrvRecord < DomainDnsRecord
  include Serde::Auto

  @[JSON::Field(key: "nameTarget")]
  property name_target : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property port : Int32?
  property priority : Int32?
  property protocol : String?
  property service : String?
  property weight : Int32?
end
