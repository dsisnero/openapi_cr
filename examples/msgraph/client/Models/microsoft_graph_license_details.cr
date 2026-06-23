require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLicenseDetails < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "servicePlans")]
  property service_plans : Array(JSON::Any)?
  @[JSON::Field(key: "skuId")]
  property sku_id : String?
  @[JSON::Field(key: "skuPartNumber")]
  property sku_part_number : String?
end
