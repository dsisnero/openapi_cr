require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRubricCriterion
  include Serde::Auto

  property description : EducationItemBody?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
