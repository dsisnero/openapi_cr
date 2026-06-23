require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintTaskDefinition < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : AppIdentity?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property tasks : Array(JSON::Any)?
end
