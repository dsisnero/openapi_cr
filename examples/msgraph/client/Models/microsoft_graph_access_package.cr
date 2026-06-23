require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackage < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessPackagesIncompatibleWith")]
  property access_packages_incompatible_with : Array(JSON::Any)?
  @[JSON::Field(key: "assignmentPolicies")]
  property assignment_policies : Array(JSON::Any)?
  property catalog : AccessPackageCatalog?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "incompatibleAccessPackages")]
  property incompatible_access_packages : Array(JSON::Any)?
  @[JSON::Field(key: "incompatibleGroups")]
  property incompatible_groups : Array(JSON::Any)?
  @[JSON::Field(key: "isHidden")]
  property is_hidden : Bool?
  @[JSON::Field(key: "modifiedDateTime")]
  property modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
