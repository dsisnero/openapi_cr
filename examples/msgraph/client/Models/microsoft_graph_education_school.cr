require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationSchool < EducationOrganization
  include Serde::Auto

  property address : PhysicalAddress?
  @[JSON::Field(key: "administrativeUnit")]
  property administrative_unit : AdministrativeUnit?
  property classes : Array(JSON::Any)?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "externalPrincipalId")]
  property external_principal_id : String?
  property fax : String?
  @[JSON::Field(key: "highestGrade")]
  property highest_grade : String?
  @[JSON::Field(key: "lowestGrade")]
  property lowest_grade : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property phone : String?
  @[JSON::Field(key: "principalEmail")]
  property principal_email : String?
  @[JSON::Field(key: "principalName")]
  property principal_name : String?
  @[JSON::Field(key: "schoolNumber")]
  property school_number : String?
  property users : Array(JSON::Any)?
end
