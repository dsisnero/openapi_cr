require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationTeacher
  include Serde::Auto

  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teacherNumber")]
  property teacher_number : String?
end
