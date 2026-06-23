require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsUserFeedback
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rating : UserFeedbackRating?
  property text : String?
  property tokens : FeedbackTokenSet?
end
