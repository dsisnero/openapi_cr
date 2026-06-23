require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAssignedLicense
  include Serde::Auto

  @[JSON::Field(key: "disabledPlans")]
  property disabled_plans : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "skuId")]
  property sku_id : String?
end
