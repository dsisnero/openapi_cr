require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSLobApp < MobileLobApp
  include Serde::Auto

  @[JSON::Field(key: "buildNumber")]
  property build_number : String?
  @[JSON::Field(key: "bundleId")]
  property bundle_id : String?
  @[JSON::Field(key: "childApps")]
  property child_apps : MacOSLobChildApp?
  @[JSON::Field(key: "ignoreVersionDetection")]
  property ignore_version_detection : Bool?
  @[JSON::Field(key: "installAsManaged")]
  property install_as_managed : Bool?
  @[JSON::Field(key: "md5Hash")]
  property md5_hash : Array(String)?
  @[JSON::Field(key: "md5HashChunkSize")]
  property md5_hash_chunk_size : Int32?
  @[JSON::Field(key: "minimumSupportedOperatingSystem")]
  property minimum_supported_operating_system : MacOSMinimumOperatingSystem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "versionNumber")]
  property version_number : String?
end
