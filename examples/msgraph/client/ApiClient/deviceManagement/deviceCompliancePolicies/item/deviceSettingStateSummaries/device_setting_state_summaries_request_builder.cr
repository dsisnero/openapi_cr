require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../deviceConfigurations/item/deviceSettingStateSummaries/item/setting_state_device_summary_id_item_request_builder"


class DeviceSettingStateSummariesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceManagement/deviceCompliancePolicies/{deviceCompliancePolicy%2Did}/deviceSettingStateSummaries{?%24expand,%24orderby,%24select}"
  def [](settingStateDeviceSummary_id : String) : SettingStateDeviceSummaryIdItemRequestBuilder
    SettingStateDeviceSummaryIdItemRequestBuilder.new(
      @path_parameters.merge({"settingStateDeviceSummary_id" => settingStateDeviceSummary_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(SettingStateDeviceSummaryCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, SettingStateDeviceSummaryCollectionResponse)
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
  def post(body : SettingStateDeviceSummary, request_configuration : RequestConfiguration? = nil) : Channel(SettingStateDeviceSummary)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, SettingStateDeviceSummary)
  end

  private def to_post_request_information(body : SettingStateDeviceSummary, request_configuration : RequestConfiguration?) : RequestInfo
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
    DeviceSettingStateSummariesRequestBuilder.new(raw_url, @request_adapter)
  end
end
