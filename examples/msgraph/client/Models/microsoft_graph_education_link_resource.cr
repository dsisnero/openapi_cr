require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationLinkResource < EducationResource
  include Serde::Auto

  property link : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
