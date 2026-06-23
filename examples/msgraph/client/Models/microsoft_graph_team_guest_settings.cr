require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamGuestSettings
  include Serde::Auto

  @[JSON::Field(key: "allowCreateUpdateChannels")]
  property allow_create_update_channels : Bool?
  @[JSON::Field(key: "allowDeleteChannels")]
  property allow_delete_channels : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
