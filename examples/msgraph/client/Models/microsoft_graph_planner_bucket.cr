require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerBucket < Entity
  include Serde::Auto

  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "orderHint")]
  property order_hint : String?
  @[JSON::Field(key: "planId")]
  property plan_id : String?
  property tasks : Array(JSON::Any)?
end
