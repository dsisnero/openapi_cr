require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../base_request_builder"
require "./../../../../worksheets/item/tables/item/columns/item/filter/filter_request_builder"
require "./../../../../worksheets/item/tables/item/microsoftGraphDatabodyrange/microsoft_graph_data_body_range_request_builder"
require "./../../../../worksheets/item/tables/item/microsoftGraphHeaderrowrange/microsoft_graph_header_row_range_request_builder"
require "./../../../../worksheets/item/tables/item/rows/item/microsoftGraphRange/microsoft_graph_range_request_builder"
require "./../../../../worksheets/item/tables/item/microsoftGraphTotalrowrange/microsoft_graph_total_row_range_request_builder"


class WorkbookTableColumnIdItemRequestBuilder < BaseRequestBuilder
  def filter
    FilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_data_body_range
    MicrosoftGraphDataBodyRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_header_row_range
    MicrosoftGraphHeaderRowRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_range
    MicrosoftGraphRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_total_row_range
    MicrosoftGraphTotalRowRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/tables/{workbookTable%2Did}/columns/{workbookTableColumn%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookTableColumn)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookTableColumn)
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
  def patch(body : WorkbookTableColumn, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookTableColumn)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookTableColumn)
  end

  private def to_patch_request_information(body : WorkbookTableColumn, request_configuration : RequestConfiguration?) : RequestInfo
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
    WorkbookTableColumnIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
