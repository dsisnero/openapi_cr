require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerCategoryDescriptions
  include Serde::Auto

  property category1 : String?
  property category10 : String?
  property category11 : String?
  property category12 : String?
  property category13 : String?
  property category14 : String?
  property category15 : String?
  property category16 : String?
  property category17 : String?
  property category18 : String?
  property category19 : String?
  property category2 : String?
  property category20 : String?
  property category21 : String?
  property category22 : String?
  property category23 : String?
  property category24 : String?
  property category25 : String?
  property category3 : String?
  property category4 : String?
  property category5 : String?
  property category6 : String?
  property category7 : String?
  property category8 : String?
  property category9 : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
