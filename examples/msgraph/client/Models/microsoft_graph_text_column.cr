require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTextColumn
  include Serde::Auto

  @[JSON::Field(key: "allowMultipleLines")]
  property allow_multiple_lines : Bool?
  @[JSON::Field(key: "appendChangesToExistingText")]
  property append_changes_to_existing_text : Bool?
  @[JSON::Field(key: "linesForEditing")]
  property lines_for_editing : Int32?
  @[JSON::Field(key: "maxLength")]
  property max_length : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "textType")]
  property text_type : String?
end
