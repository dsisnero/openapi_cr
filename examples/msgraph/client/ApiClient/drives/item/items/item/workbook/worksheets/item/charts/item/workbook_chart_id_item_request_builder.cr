require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../base_request_builder"
require "./axes/axes_request_builder"
require "./dataLabels/data_labels_request_builder"
require "./title/format/format_request_builder"
require "./legend/legend_request_builder"
require "./microsoftGraphImage/microsoft_graph_image_request_builder"
require "./microsoftGraphSetdata/microsoft_graph_set_data_request_builder"
require "./microsoftGraphSetposition/microsoft_graph_set_position_request_builder"
require "./microsoftGraphWithwidth/microsoft_graph_with_width_request_builder"
require "./microsoftGraphWithwidthwithwidth/microsoft_graph_with_width_with_width_request_builder"
require "./microsoftGraphWithwidthwithwidthwithwidth/microsoft_graph_with_width_with_width_with_width_request_builder"
require "./series/series_request_builder"
require "./title/title_request_builder"
require "./../../tables/item/worksheet/worksheet_request_builder"


class WorkbookChartIdItemRequestBuilder < BaseRequestBuilder
  def axes
    AxesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def data_labels
    DataLabelsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def format
    FormatRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def legend
    LegendRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_image
    MicrosoftGraphImageRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_set_data
    MicrosoftGraphSetDataRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_set_position
    MicrosoftGraphSetPositionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_width
    MicrosoftGraphWithWidthRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_width_with_width
    MicrosoftGraphWithWidthWithWidthRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_width_with_width_with_width
    MicrosoftGraphWithWidthWithWidthWithWidthRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def series
    SeriesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def title
    TitleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/worksheets/{workbookWorksheet%2Did}/charts/{workbookChart%2Did}{?%24expand,%24select}"
  def worksheet
    WorksheetRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookChart)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookChart)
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
  def patch(body : WorkbookChart, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookChart)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookChart)
  end

  private def to_patch_request_information(body : WorkbookChart, request_configuration : RequestConfiguration?) : RequestInfo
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
    WorkbookChartIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
