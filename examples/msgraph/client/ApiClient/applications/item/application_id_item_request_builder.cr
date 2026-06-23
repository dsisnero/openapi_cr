require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./../../groups/item/createdOnBehalfOf/created_on_behalf_of_request_builder"
require "./extensionProperties/extension_properties_request_builder"
require "./../../servicePrincipals/item/federatedIdentityCredentials/federated_identity_credentials_request_builder"
require "./../../servicePrincipals/item/homeRealmDiscoveryPolicies/home_realm_discovery_policies_request_builder"
require "./logo/logo_request_builder"
require "./../../servicePrincipals/item/microsoftGraphAddkey/microsoft_graph_add_key_request_builder"
require "./../../servicePrincipals/item/microsoftGraphAddpassword/microsoft_graph_add_password_request_builder"
require "./../../users/item/microsoftGraphCheckmembergroups/microsoft_graph_check_member_groups_request_builder"
require "./../../users/item/microsoftGraphCheckmemberobjects/microsoft_graph_check_member_objects_request_builder"
require "./../../users/item/microsoftGraphGetmembergroups/microsoft_graph_get_member_groups_request_builder"
require "./../../users/item/microsoftGraphGetmemberobjects/microsoft_graph_get_member_objects_request_builder"
require "./../../servicePrincipals/item/microsoftGraphRemovekey/microsoft_graph_remove_key_request_builder"
require "./../../servicePrincipals/item/microsoftGraphRemovepassword/microsoft_graph_remove_password_request_builder"
require "./../../users/item/microsoftGraphRestore/microsoft_graph_restore_request_builder"
require "./microsoftGraphSetverifiedpublisher/microsoft_graph_set_verified_publisher_request_builder"
require "./microsoftGraphUnsetverifiedpublisher/microsoft_graph_unset_verified_publisher_request_builder"
require "./../../servicePrincipals/item/owners/owners_request_builder"
require "./../../servicePrincipals/item/tokenIssuancePolicies/token_issuance_policies_request_builder"
require "./../../servicePrincipals/item/tokenLifetimePolicies/token_lifetime_policies_request_builder"


class ApplicationIdItemRequestBuilder < BaseRequestBuilder
  def created_on_behalf_of
    CreatedOnBehalfOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extension_properties
    ExtensionPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def federated_identity_credentials
    FederatedIdentityCredentialsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def home_realm_discovery_policies
    HomeRealmDiscoveryPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def logo
    LogoRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_key
    MicrosoftGraphAddKeyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_password
    MicrosoftGraphAddPasswordRequestBuilder.new(@path_parameters, @request_adapter)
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
  def microsoft_graph_set_verified_publisher
    MicrosoftGraphSetVerifiedPublisherRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unset_verified_publisher
    MicrosoftGraphUnsetVerifiedPublisherRequestBuilder.new(@path_parameters, @request_adapter)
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
  getter url_template : String = "{+baseurl}/applications/{application%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Application)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Application)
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
  def patch(body : Application, request_configuration : RequestConfiguration? = nil) : Channel(Application)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Application)
  end

  private def to_patch_request_information(body : Application, request_configuration : RequestConfiguration?) : RequestInfo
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
    ApplicationIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
