require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppInstallExperience
  include Serde::Auto

  @[JSON::Field(key: "deviceRestartBehavior")]
  property device_restart_behavior : Win32LobAppRestartBehavior?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "runAsAccount")]
  property run_as_account : RunAsAccountType?
end
