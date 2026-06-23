require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermColumn
  include Serde::Auto

  @[JSON::Field(key: "allowMultipleValues")]
  property allow_multiple_values : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentTerm")]
  property parent_term : Term?
  @[JSON::Field(key: "showFullyQualifiedName")]
  property show_fully_qualified_name : Bool?
  @[JSON::Field(key: "termSet")]
  property term_set : Set?
end
