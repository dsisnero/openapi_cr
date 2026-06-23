require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOfficeGraphInsights < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property shared : Array(JSON::Any)?
  property trending : Array(JSON::Any)?
  property used : Array(JSON::Any)?
end
