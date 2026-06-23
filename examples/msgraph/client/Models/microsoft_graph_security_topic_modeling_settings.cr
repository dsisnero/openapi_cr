require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityTopicModelingSettings
  include Serde::Auto

  @[JSON::Field(key: "dynamicallyAdjustTopicCount")]
  property dynamically_adjust_topic_count : Bool?
  @[JSON::Field(key: "ignoreNumbers")]
  property ignore_numbers : Bool?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "topicCount")]
  property topic_count : Int32?
end
