require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./conditionalAccessPolicies/item/conditional_access_policy_id_item_request_builder"


class PoliciesRequestBuilder < BaseRequestBuilder
  def activity_based_timeout_policies
    ActivityBasedTimeoutPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def admin_consent_request_policy
    AdminConsentRequestPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def authentication_flows_policy
    AuthenticationFlowsPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def authentication_methods_policy
    AuthenticationMethodsPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def authorization_policy
    AuthorizationPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def claims_mapping_policies
    ClaimsMappingPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def conditional_access_policies
    ConditionalAccessPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def cross_tenant_access_policy
    CrossTenantAccessPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def feature_rollout_policies
    FeatureRolloutPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def home_realm_discovery_policies
    HomeRealmDiscoveryPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def identity_security_defaults_enforcement_policy
    IdentitySecurityDefaultsEnforcementPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def permission_grant_policies
    PermissionGrantPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def role_management_policies
    RoleManagementPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def role_management_policy_assignments
    RoleManagementPolicyAssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def token_issuance_policies
    TokenIssuancePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def token_lifetime_policies
    TokenLifetimePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/policies{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(PolicyRoot)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, PolicyRoot)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "GET",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def patch(body : PolicyRoot, request_configuration : RequestConfiguration? = nil) : Channel(PolicyRoot)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, PolicyRoot)
  end

  private def to_patch_request_information(body : PolicyRoot, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "PATCH",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Content-Type", "application/json")
    request_info.body = body.to_json.to_slice
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    PoliciesRequestBuilder.new(raw_url, @request_adapter)
  end
end
