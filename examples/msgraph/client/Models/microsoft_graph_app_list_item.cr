require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppListItem
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "appStoreUrl")]
  property app_store_url : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property publisher : String?
end
