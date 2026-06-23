require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallMediaState
  include Serde::Auto

  property audio : MediaState?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
