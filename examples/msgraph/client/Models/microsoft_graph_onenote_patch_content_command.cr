require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenotePatchContentCommand
  include Serde::Auto

  property action : OnenotePatchActionType?
  property content : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property position : OnenotePatchInsertPosition?
  property target : String?
end
