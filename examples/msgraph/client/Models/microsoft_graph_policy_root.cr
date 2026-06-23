require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPolicyRoot < Entity
  include Serde::Auto

  @[JSON::Field(key: "activityBasedTimeoutPolicies")]
  property activity_based_timeout_policies : Array(JSON::Any)?
  @[JSON::Field(key: "adminConsentRequestPolicy")]
  property admin_consent_request_policy : AdminConsentRequestPolicy?
  @[JSON::Field(key: "authenticationFlowsPolicy")]
  property authentication_flows_policy : AuthenticationFlowsPolicy?
  @[JSON::Field(key: "authenticationMethodsPolicy")]
  property authentication_methods_policy : AuthenticationMethodsPolicy?
  @[JSON::Field(key: "authorizationPolicy")]
  property authorization_policy : AuthorizationPolicy?
  @[JSON::Field(key: "claimsMappingPolicies")]
  property claims_mapping_policies : Array(JSON::Any)?
  @[JSON::Field(key: "conditionalAccessPolicies")]
  property conditional_access_policies : Array(JSON::Any)?
  @[JSON::Field(key: "crossTenantAccessPolicy")]
  property cross_tenant_access_policy : CrossTenantAccessPolicy?
  @[JSON::Field(key: "featureRolloutPolicies")]
  property feature_rollout_policies : Array(JSON::Any)?
  @[JSON::Field(key: "homeRealmDiscoveryPolicies")]
  property home_realm_discovery_policies : Array(JSON::Any)?
  @[JSON::Field(key: "identitySecurityDefaultsEnforcementPolicy")]
  property identity_security_defaults_enforcement_policy : IdentitySecurityDefaultsEnforcementPolicy?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "permissionGrantPolicies")]
  property permission_grant_policies : Array(JSON::Any)?
  @[JSON::Field(key: "roleManagementPolicies")]
  property role_management_policies : Array(JSON::Any)?
  @[JSON::Field(key: "roleManagementPolicyAssignments")]
  property role_management_policy_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "tokenIssuancePolicies")]
  property token_issuance_policies : Array(JSON::Any)?
  @[JSON::Field(key: "tokenLifetimePolicies")]
  property token_lifetime_policies : Array(JSON::Any)?
end
