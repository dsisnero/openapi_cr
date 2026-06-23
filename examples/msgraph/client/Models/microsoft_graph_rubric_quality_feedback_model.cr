require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRubricQualityFeedbackModel
  include Serde::Auto

  property feedback : EducationItemBody?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "qualityId")]
  property quality_id : String?
end
