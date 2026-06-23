require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryEstimateOperation < CaseOperation
  include Serde::Auto

  @[JSON::Field(key: "indexedItemCount")]
  property indexed_item_count : Int32?
  @[JSON::Field(key: "indexedItemsSize")]
  property indexed_items_size : Int32?
  @[JSON::Field(key: "mailboxCount")]
  property mailbox_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property search : EdiscoverySearch?
  @[JSON::Field(key: "siteCount")]
  property site_count : Int32?
  @[JSON::Field(key: "unindexedItemCount")]
  property unindexed_item_count : Int32?
  @[JSON::Field(key: "unindexedItemsSize")]
  property unindexed_items_size : Int32?
end
