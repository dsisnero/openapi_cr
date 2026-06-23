require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignmentRequest < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessPackage")]
  property access_package : AccessPackage?
  property answers : AccessPackageAnswer?
  property assignment : AccessPackageAssignment?
  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "requestType")]
  property request_type : AccessPackageRequestType?
  property requestor : AccessPackageSubject?
  property schedule : EntitlementManagementSchedule?
  property state : AccessPackageRequestState?
  property status : String?
end
