require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationStudent
  include Serde::Auto

  @[JSON::Field(key: "birthDate")]
  property birth_date : String?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  property gender : EducationGender?
  property grade : String?
  @[JSON::Field(key: "graduationYear")]
  property graduation_year : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "studentNumber")]
  property student_number : String?
end
