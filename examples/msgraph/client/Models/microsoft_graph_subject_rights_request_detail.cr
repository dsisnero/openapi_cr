require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubjectRightsRequestDetail
  include Serde::Auto

  @[JSON::Field(key: "excludedItemCount")]
  property excluded_item_count : Int32?
  @[JSON::Field(key: "insightCounts")]
  property insight_counts : KeyValuePair?
  @[JSON::Field(key: "itemCount")]
  property item_count : Int32?
  @[JSON::Field(key: "itemNeedReview")]
  property item_need_review : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productItemCounts")]
  property product_item_counts : KeyValuePair?
  @[JSON::Field(key: "signedOffItemCount")]
  property signed_off_item_count : Int32?
  @[JSON::Field(key: "totalItemSize")]
  property total_item_size : Int32?
end
