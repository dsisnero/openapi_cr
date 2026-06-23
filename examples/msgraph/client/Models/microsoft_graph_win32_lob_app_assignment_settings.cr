require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppAssignmentSettings < MobileAppAssignmentSettings
  include Serde::Auto

  @[JSON::Field(key: "deliveryOptimizationPriority")]
  property delivery_optimization_priority : Win32LobAppDeliveryOptimizationPriority?
  @[JSON::Field(key: "installTimeSettings")]
  property install_time_settings : MobileAppInstallTimeSettings?
  property notifications : Win32LobAppNotification?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "restartSettings")]
  property restart_settings : Win32LobAppRestartSettings?
end
