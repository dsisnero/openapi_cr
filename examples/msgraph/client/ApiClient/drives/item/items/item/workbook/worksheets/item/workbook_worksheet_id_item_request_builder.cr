require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./charts/charts_request_builder"
require "./tables/item/rows/item/microsoftGraphRange/microsoft_graph_range_request_builder"
require "./microsoftGraphUsedrange/microsoft_graph_used_range_request_builder"
require "./microsoftGraphWithaddress/microsoft_graph_with_address_request_builder"
require "./microsoftGraphWithrowwithrow/microsoft_graph_with_row_with_row_request_builder"
require "./microsoftGraphWithvaluesonly/microsoft_graph_with_valuesonly_request_builder"
require "./names/names_request_builder"
require "./pivotTables/pivot_tables_request_builder"
require "./protection/protection_request_builder"
require "./tables/tables_request_builder"


class WorkbookWorksheetIdItemRequestBuilder < BaseRequestBuilder
  def charts
    ChartsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_range
    MicrosoftGraphRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_used_range
    MicrosoftGraphUsedRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_address
    MicrosoftGraphWithAddressRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_row_with_row
    MicrosoftGraphWithRowWithRowRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_valuesonly
    MicrosoftGraphWithValuesonlyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def names
    NamesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def pivot_tables
    PivotTablesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def protection
    ProtectionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def tables
    TablesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/worksheets/{workbookWorksheet%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookWorksheet)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookWorksheet)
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
  def patch(body : WorkbookWorksheet, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookWorksheet)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookWorksheet)
  end

  private def to_patch_request_information(body : WorkbookWorksheet, request_configuration : RequestConfiguration?) : RequestInfo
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
    WorkbookWorksheetIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
