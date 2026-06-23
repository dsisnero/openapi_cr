require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkforceIntegration < ChangeTrackedEntity
  include Serde::Auto

  @[JSON::Field(key: "apiVersion")]
  property api_version : Int32?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property encryption : WorkforceIntegrationEncryption?
  @[JSON::Field(key: "isActive")]
  property is_active : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "supportedEntities")]
  property supported_entities : WorkforceIntegrationSupportedEntities?
  property url : String?
end
