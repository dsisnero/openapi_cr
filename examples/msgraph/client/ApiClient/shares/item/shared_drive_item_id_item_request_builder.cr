require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./../../sites/item/lists/item/items/item/driveItem/drive_item_request_builder"
require "./../../sites/item/lists/item/items/items_request_builder"
require "./list/list_request_builder"
require "./listItem/list_item_request_builder"
require "./permission/permission_request_builder"
require "./root/root_request_builder"
require "./site/site_request_builder"


class SharedDriveItemIdItemRequestBuilder < BaseRequestBuilder
  def drive_item
    DriveItemRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def items
    ItemsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def list
    ListRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def list_item
    ListItemRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def permission
    PermissionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def root
    RootRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def site
    SiteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/shares/{sharedDriveItem%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(SharedDriveItem)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, SharedDriveItem)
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
  def patch(body : SharedDriveItem, request_configuration : RequestConfiguration? = nil) : Channel(SharedDriveItem)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, SharedDriveItem)
  end

  private def to_patch_request_information(body : SharedDriveItem, request_configuration : RequestConfiguration?) : RequestInfo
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
    SharedDriveItemIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
