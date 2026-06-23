require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDriveItemUploadableProperties
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "fileSize")]
  property file_size : Int32?
  @[JSON::Field(key: "fileSystemInfo")]
  property file_system_info : FileSystemInfo?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
