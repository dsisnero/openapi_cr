require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationPowerPointResource < EducationResource
  include Serde::Auto

  @[JSON::Field(key: "fileUrl")]
  property file_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
