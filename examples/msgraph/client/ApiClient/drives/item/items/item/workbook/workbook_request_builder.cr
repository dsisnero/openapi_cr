require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./application/application_request_builder"
require "./comments/comments_request_builder"
require "./functions/functions_request_builder"
require "./microsoftGraphClosesession/microsoft_graph_close_session_request_builder"
require "./microsoftGraphCreatesession/microsoft_graph_create_session_request_builder"
require "./microsoftGraphRefreshsession/microsoft_graph_refresh_session_request_builder"
require "./microsoftGraphWithkey/microsoft_graph_with_key_request_builder"
require "./worksheets/item/names/names_request_builder"
require "./../../../../../users/item/onenote/operations/operations_request_builder"
require "./worksheets/item/tables/tables_request_builder"
require "./worksheets/worksheets_request_builder"


class WorkbookRequestBuilder < BaseRequestBuilder
  def application
    ApplicationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def comments
    CommentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def functions
    FunctionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_close_session
    MicrosoftGraphCloseSessionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_create_session
    MicrosoftGraphCreateSessionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_refresh_session
    MicrosoftGraphRefreshSessionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_key
    MicrosoftGraphWithKeyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def names
    NamesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def tables
    TablesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook{?%24expand,%24select}"
  def worksheets
    WorksheetsRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Workbook)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Workbook)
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
  def patch(body : Workbook, request_configuration : RequestConfiguration? = nil) : Channel(Workbook)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Workbook)
  end

  private def to_patch_request_information(body : Workbook, request_configuration : RequestConfiguration?) : RequestInfo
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
    WorkbookRequestBuilder.new(raw_url, @request_adapter)
  end
end
