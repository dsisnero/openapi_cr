require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignmentPolicy < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessPackage")]
  property access_package : AccessPackage?
  @[JSON::Field(key: "allowedTargetScope")]
  property allowed_target_scope : AllowedTargetScope?
  @[JSON::Field(key: "automaticRequestSettings")]
  property automatic_request_settings : AccessPackageAutomaticRequestSettings?
  property catalog : AccessPackageCatalog?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property expiration : ExpirationPattern?
  @[JSON::Field(key: "modifiedDateTime")]
  property modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property questions : Array(JSON::Any)?
  @[JSON::Field(key: "requestApprovalSettings")]
  property request_approval_settings : AccessPackageAssignmentApprovalSettings?
  @[JSON::Field(key: "requestorSettings")]
  property requestor_settings : AccessPackageAssignmentRequestorSettings?
  @[JSON::Field(key: "reviewSettings")]
  property review_settings : AccessPackageAssignmentReviewSettings?
  @[JSON::Field(key: "specificAllowedTargets")]
  property specific_allowed_targets : SubjectSet?
end
