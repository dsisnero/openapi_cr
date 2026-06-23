require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphWorkbookRangeFormat < Entity
  include Serde::Auto

  property borders : Array(JSON::Any)?
  @[JSON::Field(key: "columnWidth")]
  property column_width : ReferenceNumeric?
  property fill : WorkbookRangeFill?
  property font : WorkbookRangeFont?
  @[JSON::Field(key: "horizontalAlignment")]
  property horizontal_alignment : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property protection : WorkbookFormatProtection?
  @[JSON::Field(key: "rowHeight")]
  property row_height : ReferenceNumeric?
  @[JSON::Field(key: "verticalAlignment")]
  property vertical_alignment : String?
  @[JSON::Field(key: "wrapText")]
  property wrap_text : Bool?
end
