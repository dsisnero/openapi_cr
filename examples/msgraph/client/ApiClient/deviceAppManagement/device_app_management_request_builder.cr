require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./androidManagedAppProtections/android_managed_app_protections_request_builder"
require "./defaultManagedAppProtections/default_managed_app_protections_request_builder"
require "./iosManagedAppProtections/ios_managed_app_protections_request_builder"
require "./managedAppPolicies/managed_app_policies_request_builder"
require "./../users/item/managedAppRegistrations/managed_app_registrations_request_builder"
require "./managedAppStatuses/managed_app_statuses_request_builder"
require "./managedEBooks/managed_e_books_request_builder"
require "./mdmWindowsInformationProtectionPolicies/mdm_windows_information_protection_policies_request_builder"
require "./microsoftGraphSyncmicrosoftstoreforbusinessapps/microsoft_graph_sync_microsoft_store_for_business_apps_request_builder"
require "./mobileAppCategories/mobile_app_categories_request_builder"
require "./mobileAppConfigurations/mobile_app_configurations_request_builder"
require "./mobileApps/mobile_apps_request_builder"
require "./targetedManagedAppConfigurations/targeted_managed_app_configurations_request_builder"
require "./vppTokens/vpp_tokens_request_builder"
require "./windowsInformationProtectionPolicies/windows_information_protection_policies_request_builder"


class DeviceAppManagementRequestBuilder < BaseRequestBuilder
  def android_managed_app_protections
    AndroidManagedAppProtectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def default_managed_app_protections
    DefaultManagedAppProtectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def ios_managed_app_protections
    IosManagedAppProtectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_app_policies
    ManagedAppPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_app_registrations
    ManagedAppRegistrationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_app_statuses
    ManagedAppStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managede_books
    ManagedEBooksRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def mdm_windows_information_protection_policies
    MdmWindowsInformationProtectionPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sync_microsoft_store_for_business_apps
    MicrosoftGraphSyncMicrosoftStoreForBusinessAppsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def mobile_app_categories
    MobileAppCategoriesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def mobile_app_configurations
    MobileAppConfigurationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def mobile_apps
    MobileAppsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def targeted_managed_app_configurations
    TargetedManagedAppConfigurationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceAppManagement{?%24expand,%24select}"
  def vpp_tokens
    VppTokensRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def windows_information_protection_policies
    WindowsInformationProtectionPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(DeviceAppManagement)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, DeviceAppManagement)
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
  def patch(body : DeviceAppManagement, request_configuration : RequestConfiguration? = nil) : Channel(DeviceAppManagement)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, DeviceAppManagement)
  end

  private def to_patch_request_information(body : DeviceAppManagement, request_configuration : RequestConfiguration?) : RequestInfo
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
    DeviceAppManagementRequestBuilder.new(raw_url, @request_adapter)
  end
end
