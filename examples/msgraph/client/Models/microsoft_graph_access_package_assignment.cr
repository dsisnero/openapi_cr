require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessPackage")]
  property access_package : AccessPackage?
  @[JSON::Field(key: "assignmentPolicy")]
  property assignment_policy : AccessPackageAssignmentPolicy?
  @[JSON::Field(key: "expiredDateTime")]
  property expired_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property schedule : EntitlementManagementSchedule?
  property state : AccessPackageAssignmentState?
  property status : String?
  property target : AccessPackageSubject?
end
