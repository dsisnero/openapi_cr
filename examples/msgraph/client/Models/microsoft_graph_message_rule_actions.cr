require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMessageRuleActions
  include Serde::Auto

  @[JSON::Field(key: "assignCategories")]
  property assign_categories : Array(String)?
  @[JSON::Field(key: "copyToFolder")]
  property copy_to_folder : String?
  property delete : Bool?
  @[JSON::Field(key: "forwardAsAttachmentTo")]
  property forward_as_attachment_to : Recipient?
  @[JSON::Field(key: "forwardTo")]
  property forward_to : Recipient?
  @[JSON::Field(key: "markAsRead")]
  property mark_as_read : Bool?
  @[JSON::Field(key: "markImportance")]
  property mark_importance : Importance?
  @[JSON::Field(key: "moveToFolder")]
  property move_to_folder : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "permanentDelete")]
  property permanent_delete : Bool?
  @[JSON::Field(key: "redirectTo")]
  property redirect_to : Recipient?
  @[JSON::Field(key: "stopProcessingRules")]
  property stop_processing_rules : Bool?
end
