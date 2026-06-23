require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRichLongRunningOperation < LongRunningOperation
  include Serde::Auto

  property error : PublicError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "percentageComplete")]
  property percentage_complete : Int32?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
  property type : String?
end
