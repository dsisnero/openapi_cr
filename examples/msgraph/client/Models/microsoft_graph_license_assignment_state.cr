require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLicenseAssignmentState
  include Serde::Auto

  @[JSON::Field(key: "assignedByGroup")]
  property assigned_by_group : String?
  @[JSON::Field(key: "disabledPlans")]
  property disabled_plans : Array(String)?
  property error : String?
  @[JSON::Field(key: "lastUpdatedDateTime")]
  property last_updated_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "skuId")]
  property sku_id : String?
  property state : String?
end
