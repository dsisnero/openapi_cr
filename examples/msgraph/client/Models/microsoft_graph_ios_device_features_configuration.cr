require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosDeviceFeaturesConfiguration < AppleDeviceFeaturesConfigurationBase
  include Serde::Auto

  @[JSON::Field(key: "assetTagTemplate")]
  property asset_tag_template : String?
  @[JSON::Field(key: "homeScreenDockIcons")]
  property home_screen_dock_icons : IosHomeScreenItem?
  @[JSON::Field(key: "homeScreenPages")]
  property home_screen_pages : IosHomeScreenPage?
  @[JSON::Field(key: "lockScreenFootnote")]
  property lock_screen_footnote : String?
  @[JSON::Field(key: "notificationSettings")]
  property notification_settings : IosNotificationSettings?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
