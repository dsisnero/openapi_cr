require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingQuestionAnswer
  include Serde::Auto

  property answer : String?
  @[JSON::Field(key: "answerInputType")]
  property answer_input_type : AnswerInputType?
  @[JSON::Field(key: "answerOptions")]
  property answer_options : Array(String)?
  @[JSON::Field(key: "isRequired")]
  property is_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property question : String?
  @[JSON::Field(key: "questionId")]
  property question_id : String?
  @[JSON::Field(key: "selectedOptions")]
  property selected_options : Array(String)?
end
