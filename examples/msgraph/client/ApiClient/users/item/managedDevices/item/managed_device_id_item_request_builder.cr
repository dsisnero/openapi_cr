require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"


class ManagedDeviceIdItemRequestBuilder < BaseRequestBuilder
  def device_category
    DeviceCategoryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_compliance_policy_states
    DeviceCompliancePolicyStatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_configuration_states
    DeviceConfigurationStatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bypass_activation_lock
    MicrosoftGraphBypassActivationLockRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_clean_windows_device
    MicrosoftGraphCleanWindowsDeviceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_delete_user_from_shared_apple_device
    MicrosoftGraphDeleteUserFromSharedAppleDeviceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_disable_lost_mode
    MicrosoftGraphDisableLostModeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_locate_device
    MicrosoftGraphLocateDeviceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_logout_shared_apple_device_active_user
    MicrosoftGraphLogoutSharedAppleDeviceActiveUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reboot_now
    MicrosoftGraphRebootNowRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_recover_passcode
    MicrosoftGraphRecoverPasscodeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remote_lock
    MicrosoftGraphRemoteLockRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_request_remote_assistance
    MicrosoftGraphRequestRemoteAssistanceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reset_passcode
    MicrosoftGraphResetPasscodeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_retire
    MicrosoftGraphRetireRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_shut_down
    MicrosoftGraphShutDownRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sync_device
    MicrosoftGraphSyncDeviceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_update_windows_device_account
    MicrosoftGraphUpdateWindowsDeviceAccountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_windows_defender_scan
    MicrosoftGraphWindowsDefenderScanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_windows_defender_update_signatures
    MicrosoftGraphWindowsDefenderUpdateSignaturesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_wipe
    MicrosoftGraphWipeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/users/{user%2Did}/managedDevices/{managedDevice%2Did}{?%24expand,%24select}"
  def users
    UsersRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ManagedDevice)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ManagedDevice)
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
  def patch(body : ManagedDevice, request_configuration : RequestConfiguration? = nil) : Channel(ManagedDevice)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ManagedDevice)
  end

  private def to_patch_request_information(body : ManagedDevice, request_configuration : RequestConfiguration?) : RequestInfo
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
    ManagedDeviceIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
