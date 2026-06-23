require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLookupColumn
  include Serde::Auto

  @[JSON::Field(key: "allowMultipleValues")]
  property allow_multiple_values : Bool?
  @[JSON::Field(key: "allowUnlimitedLength")]
  property allow_unlimited_length : Bool?
  @[JSON::Field(key: "columnName")]
  property column_name : String?
  @[JSON::Field(key: "listId")]
  property list_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "primaryLookupColumnId")]
  property primary_lookup_column_id : String?
end
