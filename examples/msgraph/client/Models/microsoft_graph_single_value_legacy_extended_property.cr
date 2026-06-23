require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSingleValueLegacyExtendedProperty < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : String?
end
