require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDirectory < Entity
  include Serde::Auto

  @[JSON::Field(key: "administrativeUnits")]
  property administrative_units : Array(JSON::Any)?
  @[JSON::Field(key: "deletedItems")]
  property deleted_items : Array(JSON::Any)?
  @[JSON::Field(key: "federationConfigurations")]
  property federation_configurations : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
