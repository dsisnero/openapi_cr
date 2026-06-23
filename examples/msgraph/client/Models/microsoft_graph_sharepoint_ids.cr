require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharepointIds
  include Serde::Auto

  @[JSON::Field(key: "listId")]
  property list_id : String?
  @[JSON::Field(key: "listItemId")]
  property list_item_id : String?
  @[JSON::Field(key: "listItemUniqueId")]
  property list_item_unique_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "siteId")]
  property site_id : String?
  @[JSON::Field(key: "siteUrl")]
  property site_url : String?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  @[JSON::Field(key: "webId")]
  property web_id : String?
end
