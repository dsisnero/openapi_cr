require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../identityGovernance/entitlementManagement/assignments/assignments_request_builder"
require "./../../../education/users/item/assignments/item/categories/categories_request_builder"
require "./../../../deviceManagement/deviceEnrollmentConfigurations/item/microsoftGraphAssign/microsoft_graph_assign_request_builder"
require "./microsoftGraphManagedmobilelobapp/microsoft_graph_managed_mobile_lob_app_request_builder"
require "./microsoftGraphMobilelobapp/microsoft_graph_mobile_lob_app_request_builder"


class MobileAppIdItemRequestBuilder < BaseRequestBuilder
  def assignments
    AssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def categories
    CategoriesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_assign
    MicrosoftGraphAssignRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_managed_mobile_lob_app
    MicrosoftGraphManagedMobileLobAppRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mobile_lob_app
    MicrosoftGraphMobileLobAppRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceAppManagement/mobileApps/{mobileApp%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(MobileApp)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, MobileApp)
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
  def patch(body : MobileApp, request_configuration : RequestConfiguration? = nil) : Channel(MobileApp)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, MobileApp)
  end

  private def to_patch_request_information(body : MobileApp, request_configuration : RequestConfiguration?) : RequestInfo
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
    MobileAppIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
