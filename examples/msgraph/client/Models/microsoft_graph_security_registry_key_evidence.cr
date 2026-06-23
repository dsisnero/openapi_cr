require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityRegistryKeyEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "registryHive")]
  property registry_hive : String?
  @[JSON::Field(key: "registryKey")]
  property registry_key : String?
end
