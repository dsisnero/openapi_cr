require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMailSearchFolder < MailFolder
  include Serde::Auto

  @[JSON::Field(key: "filterQuery")]
  property filter_query : String?
  @[JSON::Field(key: "includeNestedFolders")]
  property include_nested_folders : Bool?
  @[JSON::Field(key: "isSupported")]
  property is_supported : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sourceFolderIds")]
  property source_folder_ids : Array(String)?
end
