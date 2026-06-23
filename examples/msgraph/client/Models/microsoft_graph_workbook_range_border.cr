require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookRangeBorder < Entity
  include Serde::Auto

  property color : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sideIndex")]
  property side_index : String?
  property style : String?
  property weight : String?
end
