require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./../../users/item/outlook/masterCategories/master_categories_request_builder"
require "./../../users/item/outlook/microsoftGraphSupportedlanguages/microsoft_graph_supported_languages_request_builder"
require "./../../users/item/outlook/microsoftGraphSupportedtimezones/microsoft_graph_supported_time_zones_request_builder"
require "./../../users/item/outlook/microsoftGraphWithtimezonestandard/microsoft_graph_with_timezonestandard_request_builder"


class OutlookRequestBuilder < BaseRequestBuilder
  def master_categories
    MasterCategoriesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_supported_languages
    MicrosoftGraphSupportedLanguagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_supported_time_zones
    MicrosoftGraphSupportedTimeZonesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_timezonestandard
    MicrosoftGraphWithTimezonestandardRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/outlook{?%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(OutlookUser)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, OutlookUser)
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
    OutlookRequestBuilder.new(raw_url, @request_adapter)
  end
end
