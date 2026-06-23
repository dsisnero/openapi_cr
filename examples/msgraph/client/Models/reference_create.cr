require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class ReferenceCreate
  include Serde::Auto

  @[JSON::Field(key: "@odata.id")]
  property odata_id : String?
end
