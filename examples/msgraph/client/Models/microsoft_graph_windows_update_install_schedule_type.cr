require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsUpdateInstallScheduleType
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.windowsUpdateActiveHoursInstall: microsoft.graph.windowsUpdateActiveHoursInstall, #microsoft.graph.windowsUpdateScheduledInstall: microsoft.graph.windowsUpdateScheduledInstall}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
