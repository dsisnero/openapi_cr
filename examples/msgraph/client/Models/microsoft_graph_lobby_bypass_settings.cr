require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLobbyBypassSettings
  include Serde::Auto

  @[JSON::Field(key: "isDialInBypassEnabled")]
  property is_dial_in_bypass_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property scope : LobbyBypassScope?
end
