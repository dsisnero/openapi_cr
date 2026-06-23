require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkHostedContent < Entity
  include Serde::Auto

  @[JSON::Field(key: "contentBytes")]
  property content_bytes : Bytes?
  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
