require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLinkedResource < Entity
  include Serde::Auto

  @[JSON::Field(key: "applicationName")]
  property application_name : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
