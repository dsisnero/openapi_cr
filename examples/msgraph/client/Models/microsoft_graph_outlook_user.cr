require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOutlookUser < Entity
  include Serde::Auto

  @[JSON::Field(key: "masterCategories")]
  property master_categories : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
