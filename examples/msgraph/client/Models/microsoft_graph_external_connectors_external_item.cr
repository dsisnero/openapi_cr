require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsExternalItem < Entity
  include Serde::Auto

  property acl : Acl?
  property content : ExternalItemContent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property properties : Properties?
end
