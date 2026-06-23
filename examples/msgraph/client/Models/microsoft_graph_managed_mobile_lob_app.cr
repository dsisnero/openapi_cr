require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedMobileLobApp < ManagedApp
  include Serde::Auto

  @[JSON::Field(key: "committedContentVersion")]
  property committed_content_version : String?
  @[JSON::Field(key: "contentVersions")]
  property content_versions : Array(JSON::Any)?
  @[JSON::Field(key: "fileName")]
  property file_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
end
