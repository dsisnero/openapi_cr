require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharedInsight < Entity
  include Serde::Auto

  @[JSON::Field(key: "lastShared")]
  property last_shared : SharingDetail?
  @[JSON::Field(key: "lastSharedMethod")]
  property last_shared_method : Entity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : Entity?
  @[JSON::Field(key: "resourceReference")]
  property resource_reference : ResourceReference?
  @[JSON::Field(key: "resourceVisualization")]
  property resource_visualization : ResourceVisualization?
  @[JSON::Field(key: "sharingHistory")]
  property sharing_history : SharingDetail?
end
