require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./appRoleAssignedTo/app_role_assigned_to_request_builder"
require "./../../users/item/appRoleAssignments/app_role_assignments_request_builder"
require "./claimsMappingPolicies/claims_mapping_policies_request_builder"
require "./../../users/item/createdObjects/created_objects_request_builder"
require "./delegatedPermissionClassifications/delegated_permission_classifications_request_builder"
require "./endpoints/endpoints_request_builder"
require "./federatedIdentityCredentials/federated_identity_credentials_request_builder"
require "./homeRealmDiscoveryPolicies/home_realm_discovery_policies_request_builder"
require "./../../users/item/memberOf/member_of_request_builder"
require "./microsoftGraphAddkey/microsoft_graph_add_key_request_builder"
require "./microsoftGraphAddpassword/microsoft_graph_add_password_request_builder"
require "./microsoftGraphAddtokensigningcertificate/microsoft_graph_add_token_signing_certificate_request_builder"
require "./../../users/item/microsoftGraphCheckmembergroups/microsoft_graph_check_member_groups_request_builder"
require "./../../users/item/microsoftGraphCheckmemberobjects/microsoft_graph_check_member_objects_request_builder"
require "./../../users/item/microsoftGraphGetmembergroups/microsoft_graph_get_member_groups_request_builder"
require "./../../users/item/microsoftGraphGetmemberobjects/microsoft_graph_get_member_objects_request_builder"
require "./microsoftGraphRemovekey/microsoft_graph_remove_key_request_builder"
require "./microsoftGraphRemovepassword/microsoft_graph_remove_password_request_builder"
require "./../../users/item/microsoftGraphRestore/microsoft_graph_restore_request_builder"
require "./../../users/item/oauth2PermissionGrants/oauth2_permission_grants_request_builder"
require "./../../users/item/ownedObjects/owned_objects_request_builder"
require "./owners/owners_request_builder"
require "./tokenIssuancePolicies/token_issuance_policies_request_builder"
require "./tokenLifetimePolicies/token_lifetime_policies_request_builder"
require "./../../users/item/transitiveMemberOf/transitive_member_of_request_builder"


class ServicePrincipalIdItemRequestBuilder < BaseRequestBuilder
  def app_role_assigned_to
    AppRoleAssignedToRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def app_role_assignments
    AppRoleAssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def claims_mapping_policies
    ClaimsMappingPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def created_objects
    CreatedObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def delegated_permission_classifications
    DelegatedPermissionClassificationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def endpoints
    EndpointsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def federated_identity_credentials
    FederatedIdentityCredentialsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def home_realm_discovery_policies
    HomeRealmDiscoveryPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def member_of
    MemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_key
    MicrosoftGraphAddKeyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_password
    MicrosoftGraphAddPasswordRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_token_signing_certificate
    MicrosoftGraphAddTokenSigningCertificateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_groups
    MicrosoftGraphCheckMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_objects
    MicrosoftGraphCheckMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_groups
    MicrosoftGraphGetMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_objects
    MicrosoftGraphGetMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remove_key
    MicrosoftGraphRemoveKeyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remove_password
    MicrosoftGraphRemovePasswordRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_restore
    MicrosoftGraphRestoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def oauth2_permission_grants
    Oauth2PermissionGrantsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def owned_objects
    OwnedObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def owners
    OwnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def token_issuance_policies
    TokenIssuancePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def token_lifetime_policies
    TokenLifetimePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def transitive_member_of
    TransitiveMemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/servicePrincipals/{servicePrincipal%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def delete(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_delete_request_information(request_configuration)
    @request_adapter.send_no_content(request_info)
  end

  private def to_delete_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "DELETE",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ServicePrincipal)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ServicePrincipal)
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
  def patch(body : ServicePrincipal, request_configuration : RequestConfiguration? = nil) : Channel(ServicePrincipal)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ServicePrincipal)
  end

  private def to_patch_request_information(body : ServicePrincipal, request_configuration : RequestConfiguration?) : RequestInfo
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
    ServicePrincipalIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
