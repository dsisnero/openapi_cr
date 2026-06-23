require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubscribedSku < Entity
  include Serde::Auto

  @[JSON::Field(key: "appliesTo")]
  property applies_to : String?
  @[JSON::Field(key: "capabilityStatus")]
  property capability_status : String?
  @[JSON::Field(key: "consumedUnits")]
  property consumed_units : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "prepaidUnits")]
  property prepaid_units : LicenseUnitsDetail?
  @[JSON::Field(key: "servicePlans")]
  property service_plans : Array(JSON::Any)?
  @[JSON::Field(key: "skuId")]
  property sku_id : String?
  @[JSON::Field(key: "skuPartNumber")]
  property sku_part_number : String?
end
