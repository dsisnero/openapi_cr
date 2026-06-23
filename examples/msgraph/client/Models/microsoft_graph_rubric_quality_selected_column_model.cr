require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRubricQualitySelectedColumnModel
  include Serde::Auto

  @[JSON::Field(key: "columnId")]
  property column_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "qualityId")]
  property quality_id : String?
end
