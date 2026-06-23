require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingCustomQuestion < Entity
  include Serde::Auto

  @[JSON::Field(key: "answerInputType")]
  property answer_input_type : AnswerInputType?
  @[JSON::Field(key: "answerOptions")]
  property answer_options : Array(String)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
