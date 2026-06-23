require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDocumentSetVersionItem
  include Serde::Auto

  @[JSON::Field(key: "itemId")]
  property item_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property title : String?
  @[JSON::Field(key: "versionId")]
  property version_id : String?
end
