require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDocumentSetContent
  include Serde::Auto

  @[JSON::Field(key: "contentType")]
  property content_type : ContentTypeInfo?
  @[JSON::Field(key: "fileName")]
  property file_name : String?
  @[JSON::Field(key: "folderName")]
  property folder_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
