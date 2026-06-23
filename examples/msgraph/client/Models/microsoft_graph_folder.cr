require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFolder
  include Serde::Auto

  @[JSON::Field(key: "childCount")]
  property child_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property view : FolderView?
end
