require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageCatalog < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessPackages")]
  property access_packages : Array(JSON::Any)?
  @[JSON::Field(key: "catalogType")]
  property catalog_type : AccessPackageCatalogType?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isExternallyVisible")]
  property is_externally_visible : Bool?
  @[JSON::Field(key: "modifiedDateTime")]
  property modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : AccessPackageCatalogState?
end
