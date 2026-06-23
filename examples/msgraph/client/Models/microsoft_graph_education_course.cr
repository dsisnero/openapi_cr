require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationCourse
  include Serde::Auto

  @[JSON::Field(key: "courseNumber")]
  property course_number : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property subject : String?
end
