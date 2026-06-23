require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppHostedMediaConfig < MediaConfig
  include Serde::Auto

  property blob : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
