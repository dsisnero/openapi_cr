require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobApp < MobileLobApp
  include Serde::Auto

  @[JSON::Field(key: "applicableArchitectures")]
  property applicable_architectures : WindowsArchitecture?
  @[JSON::Field(key: "installCommandLine")]
  property install_command_line : String?
  @[JSON::Field(key: "installExperience")]
  property install_experience : Win32LobAppInstallExperience?
  @[JSON::Field(key: "minimumCpuSpeedInMHz")]
  property minimum_cpu_speed_inm_hz : Int32?
  @[JSON::Field(key: "minimumFreeDiskSpaceInMB")]
  property minimum_free_disk_space_in_mb : Int32?
  @[JSON::Field(key: "minimumMemoryInMB")]
  property minimum_memory_in_mb : Int32?
  @[JSON::Field(key: "minimumNumberOfProcessors")]
  property minimum_number_of_processors : Int32?
  @[JSON::Field(key: "minimumSupportedWindowsRelease")]
  property minimum_supported_windows_release : String?
  @[JSON::Field(key: "msiInformation")]
  property msi_information : Win32LobAppMsiInformation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "returnCodes")]
  property return_codes : Win32LobAppReturnCode?
  property rules : Win32LobAppRule?
  @[JSON::Field(key: "setupFilePath")]
  property setup_file_path : String?
  @[JSON::Field(key: "uninstallCommandLine")]
  property uninstall_command_line : String?
end
