require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlanner < Entity
  include Serde::Auto

  property buckets : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property plans : Array(JSON::Any)?
  property tasks : Array(JSON::Any)?
end
