require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPermissionGrantConditionSet < Entity
  include Serde::Auto

  @[JSON::Field(key: "clientApplicationIds")]
  property client_application_ids : Array(String)?
  @[JSON::Field(key: "clientApplicationPublisherIds")]
  property client_application_publisher_ids : Array(String)?
  @[JSON::Field(key: "clientApplicationTenantIds")]
  property client_application_tenant_ids : Array(String)?
  @[JSON::Field(key: "clientApplicationsFromVerifiedPublisherOnly")]
  property client_applications_from_verified_publisher_only : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "permissionClassification")]
  property permission_classification : String?
  @[JSON::Field(key: "permissionType")]
  property permission_type : PermissionType?
  property permissions : Array(String)?
  @[JSON::Field(key: "resourceApplication")]
  property resource_application : String?
end
