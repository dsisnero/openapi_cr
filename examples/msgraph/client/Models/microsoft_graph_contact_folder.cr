require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphContactFolder < Entity
  include Serde::Auto

  @[JSON::Field(key: "childFolders")]
  property child_folders : Array(JSON::Any)?
  property contacts : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentFolderId")]
  property parent_folder_id : String?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
end
