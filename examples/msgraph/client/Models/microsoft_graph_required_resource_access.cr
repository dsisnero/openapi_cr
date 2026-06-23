require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRequiredResourceAccess
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceAccess")]
  property resource_access : Array(JSON::Any)?
  @[JSON::Field(key: "resourceAppId")]
  property resource_app_id : String?
end
