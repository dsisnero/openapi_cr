require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphTrending < Entity
  include Serde::Auto

  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : Entity?
  @[JSON::Field(key: "resourceReference")]
  property resource_reference : ResourceReference?
  @[JSON::Field(key: "resourceVisualization")]
  property resource_visualization : ResourceVisualization?
  property weight : ReferenceNumeric?
end
