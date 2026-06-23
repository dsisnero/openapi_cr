require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationFeedback
  include Serde::Auto

  @[JSON::Field(key: "feedbackBy")]
  property feedback_by : IdentitySet?
  @[JSON::Field(key: "feedbackDateTime")]
  property feedback_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property text : EducationItemBody?
end
