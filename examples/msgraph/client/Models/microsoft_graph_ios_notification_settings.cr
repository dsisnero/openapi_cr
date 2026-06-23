require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosNotificationSettings
  include Serde::Auto

  @[JSON::Field(key: "alertType")]
  property alert_type : IosNotificationAlertType?
  @[JSON::Field(key: "appName")]
  property app_name : String?
  @[JSON::Field(key: "badgesEnabled")]
  property badges_enabled : Bool?
  @[JSON::Field(key: "bundleID")]
  property bundle_id : String?
  property enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property publisher : String?
  @[JSON::Field(key: "showInNotificationCenter")]
  property show_in_notification_center : Bool?
  @[JSON::Field(key: "showOnLockScreen")]
  property show_on_lock_screen : Bool?
  @[JSON::Field(key: "soundsEnabled")]
  property sounds_enabled : Bool?
end
