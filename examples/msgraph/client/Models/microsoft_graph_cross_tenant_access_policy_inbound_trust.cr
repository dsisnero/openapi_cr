require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicyInboundTrust
  include Serde::Auto

  @[JSON::Field(key: "isCompliantDeviceAccepted")]
  property is_compliant_device_accepted : Bool?
  @[JSON::Field(key: "isHybridAzureADJoinedDeviceAccepted")]
  property is_hybrid_azuread_joined_device_accepted : Bool?
  @[JSON::Field(key: "isMfaAccepted")]
  property is_mfa_accepted : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
