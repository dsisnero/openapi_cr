require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicyConfigurationPartner
  include Serde::Auto

  @[JSON::Field(key: "b2bCollaborationInbound")]
  property b2b_collaboration_inbound : CrossTenantAccessPolicyB2BSetting?
  @[JSON::Field(key: "b2bCollaborationOutbound")]
  property b2b_collaboration_outbound : CrossTenantAccessPolicyB2BSetting?
  @[JSON::Field(key: "b2bDirectConnectInbound")]
  property b2b_direct_connect_inbound : CrossTenantAccessPolicyB2BSetting?
  @[JSON::Field(key: "b2bDirectConnectOutbound")]
  property b2b_direct_connect_outbound : CrossTenantAccessPolicyB2BSetting?
  @[JSON::Field(key: "inboundTrust")]
  property inbound_trust : CrossTenantAccessPolicyInboundTrust?
  @[JSON::Field(key: "isServiceProvider")]
  property is_service_provider : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
