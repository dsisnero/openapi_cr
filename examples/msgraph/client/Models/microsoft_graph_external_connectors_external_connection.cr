require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsExternalConnection < Entity
  include Serde::Auto

  property configuration : Configuration?
  property description : String?
  property groups : Array(JSON::Any)?
  property items : Array(JSON::Any)?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property schema : Schema?
  property state : ConnectionState?
end
