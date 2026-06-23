require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamMemberSettings
  include Serde::Auto

  @[JSON::Field(key: "allowAddRemoveApps")]
  property allow_add_remove_apps : Bool?
  @[JSON::Field(key: "allowCreatePrivateChannels")]
  property allow_create_private_channels : Bool?
  @[JSON::Field(key: "allowCreateUpdateChannels")]
  property allow_create_update_channels : Bool?
  @[JSON::Field(key: "allowCreateUpdateRemoveConnectors")]
  property allow_create_update_remove_connectors : Bool?
  @[JSON::Field(key: "allowCreateUpdateRemoveTabs")]
  property allow_create_update_remove_tabs : Bool?
  @[JSON::Field(key: "allowDeleteChannels")]
  property allow_delete_channels : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
