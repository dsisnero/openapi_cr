require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationRoot
  include Serde::Auto

  property classes : Array(JSON::Any)?
  property me : EducationUser?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property schools : Array(JSON::Any)?
  property users : Array(JSON::Any)?
end
