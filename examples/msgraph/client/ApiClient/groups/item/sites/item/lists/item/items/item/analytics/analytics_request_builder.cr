require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../drives/item/items/item/analytics/allTime/all_time_request_builder"
require "./../../../../../../../../../drives/item/items/item/analytics/itemActivityStats/item_activity_stats_request_builder"
require "./../../../../../../../../../drives/item/items/item/analytics/lastSevenDays/last_seven_days_request_builder"


class AnalyticsRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}/items/{listItem%2Did}/analytics{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ItemAnalytics)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ItemAnalytics)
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
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    AnalyticsRequestBuilder.new(raw_url, @request_adapter)
  end
end
