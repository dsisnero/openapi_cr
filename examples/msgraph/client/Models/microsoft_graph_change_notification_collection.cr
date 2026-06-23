require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChangeNotificationCollection
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "validationTokens")]
  property validation_tokens : Array(String)?
  property value : Array(JSON::Any)?
end
