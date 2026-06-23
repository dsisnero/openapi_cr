require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingQuestionAssignment
  include Serde::Auto

  @[JSON::Field(key: "isRequired")]
  property is_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "questionId")]
  property question_id : String?
end
