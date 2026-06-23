require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphContract < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "contractType")]
  property contract_type : String?
  @[JSON::Field(key: "customerId")]
  property customer_id : String?
  @[JSON::Field(key: "defaultDomainName")]
  property default_domain_name : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
