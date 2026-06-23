require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInferenceClassificationOverride < Entity
  include Serde::Auto

  @[JSON::Field(key: "classifyAs")]
  property classify_as : InferenceClassificationType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "senderEmailAddress")]
  property sender_email_address : EmailAddress?
end
