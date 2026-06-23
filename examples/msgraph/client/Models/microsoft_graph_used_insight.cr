require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUsedInsight < Entity
  include Serde::Auto

  @[JSON::Field(key: "lastUsed")]
  property last_used : UsageDetails?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : Entity?
  @[JSON::Field(key: "resourceReference")]
  property resource_reference : ResourceReference?
  @[JSON::Field(key: "resourceVisualization")]
  property resource_visualization : ResourceVisualization?
end
