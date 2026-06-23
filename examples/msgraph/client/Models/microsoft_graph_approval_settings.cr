require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApprovalSettings
  include Serde::Auto

  @[JSON::Field(key: "approvalMode")]
  property approval_mode : String?
  @[JSON::Field(key: "approvalStages")]
  property approval_stages : UnifiedApprovalStage?
  @[JSON::Field(key: "isApprovalRequired")]
  property is_approval_required : Bool?
  @[JSON::Field(key: "isApprovalRequiredForExtension")]
  property is_approval_required_for_extension : Bool?
  @[JSON::Field(key: "isRequestorJustificationRequired")]
  property is_requestor_justification_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
