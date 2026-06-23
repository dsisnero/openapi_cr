require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourceAction
  include Serde::Auto

  @[JSON::Field(key: "allowedResourceActions")]
  property allowed_resource_actions : Array(String)?
  @[JSON::Field(key: "notAllowedResourceActions")]
  property not_allowed_resource_actions : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
