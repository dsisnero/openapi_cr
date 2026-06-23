require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMediaPrompt < Prompt
  include Serde::Auto

  @[JSON::Field(key: "mediaInfo")]
  property media_info : MediaInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
