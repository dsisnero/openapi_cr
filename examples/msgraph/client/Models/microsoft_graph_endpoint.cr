require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEndpoint < DirectoryObject
  include Serde::Auto

  property capability : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "providerId")]
  property provider_id : String?
  @[JSON::Field(key: "providerName")]
  property provider_name : String?
  @[JSON::Field(key: "providerResourceId")]
  property provider_resource_id : String?
  property uri : String?
end
