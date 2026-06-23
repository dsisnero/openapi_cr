require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryCaseSettings < Entity
  include Serde::Auto

  property ocr : OcrSettings?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "redundancyDetection")]
  property redundancy_detection : RedundancyDetectionSettings?
  @[JSON::Field(key: "topicModeling")]
  property topic_modeling : TopicModelingSettings?
end
