require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./item/managed_device_mobile_app_configuration_user_status_id_item_request_builder"


class UserStatusesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceAppManagement/mobileAppConfigurations/{managedDeviceMobileAppConfiguration%2Did}/userStatuses{?%24expand,%24orderby,%24select}"
  def [](managedDeviceMobileAppConfigurationUserStatus_id : String) : ManagedDeviceMobileAppConfigurationUserStatusIdItemRequestBuilder
    ManagedDeviceMobileAppConfigurationUserStatusIdItemRequestBuilder.new(
      @path_parameters.merge({"managedDeviceMobileAppConfigurationUserStatus_id" => managedDeviceMobileAppConfigurationUserStatus_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ManagedDeviceMobileAppConfigurationUserStatusCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ManagedDeviceMobileAppConfigurationUserStatusCollectionResponse)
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
  def post(body : ManagedDeviceMobileAppConfigurationUserStatus, request_configuration : RequestConfiguration? = nil) : Channel(ManagedDeviceMobileAppConfigurationUserStatus)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, ManagedDeviceMobileAppConfigurationUserStatus)
  end

  private def to_post_request_information(body : ManagedDeviceMobileAppConfigurationUserStatus, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "POST",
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
    UserStatusesRequestBuilder.new(raw_url, @request_adapter)
  end
end
