require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../../base_request_builder"
require "./../../title/format/format_request_builder"
require "./../valueAxis/majorGridlines/major_gridlines_request_builder"
require "./../valueAxis/minorGridlines/minor_gridlines_request_builder"
require "./../../title/title_request_builder"


class CategoryAxisRequestBuilder < BaseRequestBuilder
  def format
    FormatRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def major_gridlines
    MajorGridlinesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def minor_gridlines
    MinorGridlinesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def title
    TitleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/worksheets/{workbookWorksheet%2Did}/charts/{workbookChart%2Did}/axes/categoryAxis{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookChartAxis)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookChartAxis)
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
  def patch(body : WorkbookChartAxis, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookChartAxis)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookChartAxis)
  end

  private def to_patch_request_information(body : WorkbookChartAxis, request_configuration : RequestConfiguration?) : RequestInfo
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
    CategoryAxisRequestBuilder.new(raw_url, @request_adapter)
  end
end
