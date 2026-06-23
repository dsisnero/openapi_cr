require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../base_request_builder"
require "./../../../../../worksheets/item/tables/item/sort/microsoftGraphApply/microsoft_graph_apply_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplybottomitemsfilter/microsoft_graph_apply_bottom_items_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplybottompercentfilter/microsoft_graph_apply_bottom_percent_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplycellcolorfilter/microsoft_graph_apply_cell_color_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplycustomfilter/microsoft_graph_apply_custom_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplydynamicfilter/microsoft_graph_apply_dynamic_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplyfontcolorfilter/microsoft_graph_apply_font_color_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplyiconfilter/microsoft_graph_apply_icon_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplytopitemsfilter/microsoft_graph_apply_top_items_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplytoppercentfilter/microsoft_graph_apply_top_percent_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/columns/item/filter/microsoftGraphApplyvaluesfilter/microsoft_graph_apply_values_filter_request_builder"
require "./../../../../../worksheets/item/tables/item/sort/microsoftGraphClear/microsoft_graph_clear_request_builder"


class FilterRequestBuilder < BaseRequestBuilder
  def microsoft_graph_apply
    MicrosoftGraphApplyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_bottom_items_filter
    MicrosoftGraphApplyBottomItemsFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_bottom_percent_filter
    MicrosoftGraphApplyBottomPercentFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_cell_color_filter
    MicrosoftGraphApplyCellColorFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_custom_filter
    MicrosoftGraphApplyCustomFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_dynamic_filter
    MicrosoftGraphApplyDynamicFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_font_color_filter
    MicrosoftGraphApplyFontColorFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_icon_filter
    MicrosoftGraphApplyIconFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_top_items_filter
    MicrosoftGraphApplyTopItemsFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_top_percent_filter
    MicrosoftGraphApplyTopPercentFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_values_filter
    MicrosoftGraphApplyValuesFilterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_clear
    MicrosoftGraphClearRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/tables/{workbookTable%2Did}/columns/{workbookTableColumn%2Did}/filter{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookFilter)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookFilter)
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
  def patch(body : WorkbookFilter, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookFilter)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookFilter)
  end

  private def to_patch_request_information(body : WorkbookFilter, request_configuration : RequestConfiguration?) : RequestInfo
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
    FilterRequestBuilder.new(raw_url, @request_adapter)
  end
end
