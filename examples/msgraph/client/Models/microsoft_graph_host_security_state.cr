require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphHostSecurityState
  include Serde::Auto

  property fqdn : String?
  @[JSON::Field(key: "isAzureAdJoined")]
  property is_azure_ad_joined : Bool?
  @[JSON::Field(key: "isAzureAdRegistered")]
  property is_azure_ad_registered : Bool?
  @[JSON::Field(key: "isHybridAzureDomainJoined")]
  property is_hybrid_azure_domain_joined : Bool?
  @[JSON::Field(key: "netBiosName")]
  property net_bios_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property os : String?
  @[JSON::Field(key: "privateIpAddress")]
  property private_ip_address : String?
  @[JSON::Field(key: "publicIpAddress")]
  property public_ip_address : String?
  @[JSON::Field(key: "riskScore")]
  property risk_score : String?
end
