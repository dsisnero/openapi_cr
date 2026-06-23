require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationResource
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.educationExcelResource: microsoft.graph.educationExcelResource, #microsoft.graph.educationExternalResource: microsoft.graph.educationExternalResource, #microsoft.graph.educationFileResource: microsoft.graph.educationFileResource, #microsoft.graph.educationLinkResource: microsoft.graph.educationLinkResource, #microsoft.graph.educationMediaResource: microsoft.graph.educationMediaResource, #microsoft.graph.educationPowerPointResource: microsoft.graph.educationPowerPointResource, #microsoft.graph.educationTeamsAppResource: microsoft.graph.educationTeamsAppResource, #microsoft.graph.educationWordResource: microsoft.graph.educationWordResource}

  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
