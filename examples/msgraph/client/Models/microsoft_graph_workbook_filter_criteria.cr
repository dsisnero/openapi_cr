require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookFilterCriteria
  include Serde::Auto

  property color : String?
  property criterion1 : String?
  property criterion2 : String?
  @[JSON::Field(key: "dynamicCriteria")]
  property dynamic_criteria : String?
  @[JSON::Field(key: "filterOn")]
  property filter_on : String?
  property icon : WorkbookIcon?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operator : String?
  property values : Json?
end
