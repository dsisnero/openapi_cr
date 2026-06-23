require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationOrganization < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalSource")]
  property external_source : EducationExternalSource?
  @[JSON::Field(key: "externalSourceDetail")]
  property external_source_detail : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
