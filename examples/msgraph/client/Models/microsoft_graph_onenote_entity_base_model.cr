require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenoteEntityBaseModel < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "self")]
  property self_escaped : String?
end
