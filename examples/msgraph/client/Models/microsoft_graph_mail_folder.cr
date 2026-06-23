require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMailFolder < Entity
  include Serde::Auto

  @[JSON::Field(key: "childFolderCount")]
  property child_folder_count : Int32?
  @[JSON::Field(key: "childFolders")]
  property child_folders : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isHidden")]
  property is_hidden : Bool?
  @[JSON::Field(key: "messageRules")]
  property message_rules : Array(JSON::Any)?
  property messages : Array(JSON::Any)?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentFolderId")]
  property parent_folder_id : String?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "totalItemCount")]
  property total_item_count : Int32?
  @[JSON::Field(key: "unreadItemCount")]
  property unread_item_count : Int32?
end
