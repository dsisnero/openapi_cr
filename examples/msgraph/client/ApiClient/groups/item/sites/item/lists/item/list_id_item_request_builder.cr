require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./../../../../../../sites/item/lists/item/contentTypes/item/columns/columns_request_builder"
require "./../../../../../../sites/item/lists/item/contentTypes/content_types_request_builder"
require "./../../../../../../users/item/drive/drive_request_builder"
require "./../../../../../../sites/item/lists/item/items/items_request_builder"
require "./../../../../../../users/item/onenote/operations/operations_request_builder"
require "./../../../../../../subscriptions/subscriptions_request_builder"


class ListIdItemRequestBuilder < BaseRequestBuilder
  def columns
    ColumnsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def content_types
    ContentTypesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drive
    DriveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def items
    ItemsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def subscriptions
    SubscriptionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(List)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, List)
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
  def patch(body : List, request_configuration : RequestConfiguration? = nil) : Channel(List)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, List)
  end

  private def to_patch_request_information(body : List, request_configuration : RequestConfiguration?) : RequestInfo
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
    ListIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
