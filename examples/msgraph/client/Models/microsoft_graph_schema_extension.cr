require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSchemaExtension < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : String?
  property properties : Array(JSON::Any)?
  property status : String?
  @[JSON::Field(key: "targetTypes")]
  property target_types : Array(String)?
end
