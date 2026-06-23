require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphAverageComparativeScore
  include Serde::Auto

  @[JSON::Field(key: "averageScore")]
  property average_score : ReferenceNumeric?
  property basis : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
