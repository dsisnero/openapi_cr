require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintUsage < Entity
  include Serde::Auto

  @[JSON::Field(key: "completedBlackAndWhiteJobCount")]
  property completed_black_and_white_job_count : Int32?
  @[JSON::Field(key: "completedColorJobCount")]
  property completed_color_job_count : Int32?
  @[JSON::Field(key: "incompleteJobCount")]
  property incomplete_job_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "usageDate")]
  property usage_date : String?
end
