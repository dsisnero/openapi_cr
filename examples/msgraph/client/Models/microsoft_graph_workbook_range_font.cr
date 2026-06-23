require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphWorkbookRangeFont < Entity
  include Serde::Auto

  property bold : Bool?
  property color : String?
  property italic : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : ReferenceNumeric?
  property underline : String?
end
