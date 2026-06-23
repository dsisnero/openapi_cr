require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageSubject < Entity
  include Serde::Auto

  @[JSON::Field(key: "connectedOrganization")]
  property connected_organization : ConnectedOrganization?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property email : String?
  @[JSON::Field(key: "objectId")]
  property object_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onPremisesSecurityIdentifier")]
  property on_premises_security_identifier : String?
  @[JSON::Field(key: "principalName")]
  property principal_name : String?
  @[JSON::Field(key: "subjectType")]
  property subject_type : AccessPackageSubjectType?
end
