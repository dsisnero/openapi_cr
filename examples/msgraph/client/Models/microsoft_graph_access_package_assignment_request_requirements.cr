require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignmentRequestRequirements
  include Serde::Auto

  @[JSON::Field(key: "allowCustomAssignmentSchedule")]
  property allow_custom_assignment_schedule : Bool?
  @[JSON::Field(key: "isApprovalRequiredForAdd")]
  property is_approval_required_for_add : Bool?
  @[JSON::Field(key: "isApprovalRequiredForUpdate")]
  property is_approval_required_for_update : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "policyDescription")]
  property policy_description : String?
  @[JSON::Field(key: "policyDisplayName")]
  property policy_display_name : String?
  @[JSON::Field(key: "policyId")]
  property policy_id : String?
  property questions : Array(JSON::Any)?
  property schedule : EntitlementManagementSchedule?
end
