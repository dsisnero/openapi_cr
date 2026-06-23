require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class BaseCollectionPaginationCountResponse
  include Serde::Auto

  @[JSON::Field(key: "@odata.count")]
  property odata_count : Int32?
  @[JSON::Field(key: "odata_nextLink")]
  property odata_next_link : String?
end
