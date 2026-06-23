require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../worksheets/item/tables/item/sort/microsoftGraphApply/microsoft_graph_apply_request_builder"
require "./../../../worksheets/item/tables/item/sort/microsoftGraphClear/microsoft_graph_clear_request_builder"
require "./../../../worksheets/item/tables/item/sort/microsoftGraphReapply/microsoft_graph_reapply_request_builder"


class SortRequestBuilder < BaseRequestBuilder
  def microsoft_graph_apply
    MicrosoftGraphApplyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_clear
    MicrosoftGraphClearRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reapply
    MicrosoftGraphReapplyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/tables/{workbookTable%2Did}/sort{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookTableSort)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookTableSort)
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
  def patch(body : WorkbookTableSort, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookTableSort)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookTableSort)
  end

  private def to_patch_request_information(body : WorkbookTableSort, request_configuration : RequestConfiguration?) : RequestInfo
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
    SortRequestBuilder.new(raw_url, @request_adapter)
  end
end
