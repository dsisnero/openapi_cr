require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEntitlementManagement < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessPackageAssignmentApprovals")]
  property access_package_assignment_approvals : Array(JSON::Any)?
  @[JSON::Field(key: "accessPackages")]
  property access_packages : Array(JSON::Any)?
  @[JSON::Field(key: "assignmentPolicies")]
  property assignment_policies : Array(JSON::Any)?
  @[JSON::Field(key: "assignmentRequests")]
  property assignment_requests : Array(JSON::Any)?
  property assignments : Array(JSON::Any)?
  property catalogs : Array(JSON::Any)?
  @[JSON::Field(key: "connectedOrganizations")]
  property connected_organizations : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property settings : EntitlementManagementSettings?
end
