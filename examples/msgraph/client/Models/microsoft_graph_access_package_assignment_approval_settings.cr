require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignmentApprovalSettings
  include Serde::Auto

  @[JSON::Field(key: "isApprovalRequiredForAdd")]
  property is_approval_required_for_add : Bool?
  @[JSON::Field(key: "isApprovalRequiredForUpdate")]
  property is_approval_required_for_update : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property stages : AccessPackageApprovalStage?
end
