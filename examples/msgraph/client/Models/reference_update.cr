require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class ReferenceUpdate
  include Serde::Auto

  @[JSON::Field(key: "@odata.id")]
  property odata_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
