require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./branding/branding_request_builder"
require "./certificateBasedAuthConfiguration/certificate_based_auth_configuration_request_builder"
require "./../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../users/item/microsoftGraphCheckmembergroups/microsoft_graph_check_member_groups_request_builder"
require "./../../users/item/microsoftGraphCheckmemberobjects/microsoft_graph_check_member_objects_request_builder"
require "./../../users/item/microsoftGraphGetmembergroups/microsoft_graph_get_member_groups_request_builder"
require "./../../users/item/microsoftGraphGetmemberobjects/microsoft_graph_get_member_objects_request_builder"
require "./../../users/item/microsoftGraphRestore/microsoft_graph_restore_request_builder"
require "./microsoftGraphSetmobiledevicemanagementauthority/microsoft_graph_set_mobile_device_management_authority_request_builder"


class OrganizationIdItemRequestBuilder < BaseRequestBuilder
  def branding
    BrandingRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def certificate_based_auth_configuration
    CertificateBasedAuthConfigurationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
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
  def microsoft_graph_restore
    MicrosoftGraphRestoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_set_mobile_device_management_authority
    MicrosoftGraphSetMobileDeviceManagementAuthorityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/organization/{organization%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Organization)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Organization)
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
  def patch(body : Organization, request_configuration : RequestConfiguration? = nil) : Channel(Organization)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Organization)
  end

  private def to_patch_request_information(body : Organization, request_configuration : RequestConfiguration?) : RequestInfo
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
    OrganizationIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
