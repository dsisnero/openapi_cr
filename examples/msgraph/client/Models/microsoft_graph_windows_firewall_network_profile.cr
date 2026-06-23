require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsFirewallNetworkProfile
  include Serde::Auto

  @[JSON::Field(key: "authorizedApplicationRulesFromGroupPolicyMerged")]
  property authorized_application_rules_from_group_policy_merged : Bool?
  @[JSON::Field(key: "connectionSecurityRulesFromGroupPolicyMerged")]
  property connection_security_rules_from_group_policy_merged : Bool?
  @[JSON::Field(key: "firewallEnabled")]
  property firewall_enabled : StateManagementSetting?
  @[JSON::Field(key: "globalPortRulesFromGroupPolicyMerged")]
  property global_port_rules_from_group_policy_merged : Bool?
  @[JSON::Field(key: "inboundConnectionsBlocked")]
  property inbound_connections_blocked : Bool?
  @[JSON::Field(key: "inboundNotificationsBlocked")]
  property inbound_notifications_blocked : Bool?
  @[JSON::Field(key: "incomingTrafficBlocked")]
  property incoming_traffic_blocked : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "outboundConnectionsBlocked")]
  property outbound_connections_blocked : Bool?
  @[JSON::Field(key: "policyRulesFromGroupPolicyMerged")]
  property policy_rules_from_group_policy_merged : Bool?
  @[JSON::Field(key: "securedPacketExemptionAllowed")]
  property secured_packet_exemption_allowed : Bool?
  @[JSON::Field(key: "stealthModeBlocked")]
  property stealth_mode_blocked : Bool?
  @[JSON::Field(key: "unicastResponsesToMulticastBroadcastsBlocked")]
  property unicast_responses_to_multicast_broadcasts_blocked : Bool?
end
