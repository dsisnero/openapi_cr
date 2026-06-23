require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityRegistryValueEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "registryHive")]
  property registry_hive : String?
  @[JSON::Field(key: "registryKey")]
  property registry_key : String?
  @[JSON::Field(key: "registryValue")]
  property registry_value : String?
  @[JSON::Field(key: "registryValueName")]
  property registry_value_name : String?
  @[JSON::Field(key: "registryValueType")]
  property registry_value_type : String?
end
