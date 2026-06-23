require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityRedundancyDetectionSettings
  include Serde::Auto

  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "maxWords")]
  property max_words : Int32?
  @[JSON::Field(key: "minWords")]
  property min_words : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "similarityThreshold")]
  property similarity_threshold : Int32?
end
