require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityVmMetadata
  include Serde::Auto

  @[JSON::Field(key: "cloudProvider")]
  property cloud_provider : VmCloudProvider?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
  @[JSON::Field(key: "subscriptionId")]
  property subscription_id : String?
  @[JSON::Field(key: "vmId")]
  property vm_id : String?
end
