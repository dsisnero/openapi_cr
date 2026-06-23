require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSortProperty
  include Serde::Auto

  @[JSON::Field(key: "isDescending")]
  property is_descending : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
