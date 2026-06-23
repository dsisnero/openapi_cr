require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServiceHostedMediaConfig < MediaConfig
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "preFetchMedia")]
  property pre_fetch_media : MediaInfo?
end
