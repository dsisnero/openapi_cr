require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFolderView
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sortBy")]
  property sort_by : String?
  @[JSON::Field(key: "sortOrder")]
  property sort_order : String?
  @[JSON::Field(key: "viewType")]
  property view_type : String?
end
