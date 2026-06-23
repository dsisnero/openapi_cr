require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../identityGovernance/entitlementManagement/assignments/assignments_request_builder"
require "./deviceStatusSummary/device_status_summary_request_builder"
require "./../../../deviceManagement/deviceConfigurations/item/deviceStatuses/device_statuses_request_builder"
require "./../../../deviceManagement/deviceEnrollmentConfigurations/item/microsoftGraphAssign/microsoft_graph_assign_request_builder"
require "./userStatusSummary/user_status_summary_request_builder"
require "./../../../deviceManagement/deviceConfigurations/item/userStatuses/user_statuses_request_builder"


class ManagedDeviceMobileAppConfigurationIdItemRequestBuilder < BaseRequestBuilder
  def assignments
    AssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_status_summary
    DeviceStatusSummaryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_statuses
    DeviceStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_assign
    MicrosoftGraphAssignRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceAppManagement/mobileAppConfigurations/{managedDeviceMobileAppConfiguration%2Did}{?%24expand,%24select}"
  def user_status_summary
    UserStatusSummaryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def user_statuses
    UserStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ManagedDeviceMobileAppConfiguration)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ManagedDeviceMobileAppConfiguration)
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
  def patch(body : ManagedDeviceMobileAppConfiguration, request_configuration : RequestConfiguration? = nil) : Channel(ManagedDeviceMobileAppConfiguration)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ManagedDeviceMobileAppConfiguration)
  end

  private def to_patch_request_information(body : ManagedDeviceMobileAppConfiguration, request_configuration : RequestConfiguration?) : RequestInfo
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
    ManagedDeviceMobileAppConfigurationIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
