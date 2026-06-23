require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../../../../../../sites/item/lists/item/items/item/analytics/analytics_request_builder"
require "./../../../../../../../../sites/item/lists/item/items/item/documentSetVersions/document_set_versions_request_builder"
require "./../../../../../../../../sites/item/lists/item/items/item/driveItem/drive_item_request_builder"
require "./../../../../../../../../sites/item/lists/item/items/item/versions/item/fields/fields_request_builder"
require "./../../../../../../../../sites/item/microsoftGraphGetactivitiesbyinterval/microsoft_graph_get_activities_by_interval_request_builder"
require "./../../../../../../../../sites/item/microsoftGraphWithstartdatetimewithstartdatetimewithstartdatetime/microsoft_graph_with_startdatetime_with_startdatetime_with_startdatetime_request_builder"
require "./../../../../../../../../sites/item/lists/item/items/item/versions/versions_request_builder"


class ListItemIdItemRequestBuilder < BaseRequestBuilder
  def analytics
    AnalyticsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def document_set_versions
    DocumentSetVersionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drive_item
    DriveItemRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def fields
    FieldsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_activities_by_interval
    MicrosoftGraphGetActivitiesByIntervalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_startdatetime_with_startdatetime_with_startdatetime
    MicrosoftGraphWithStartdatetimeWithStartdatetimeWithStartdatetimeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}/items/{listItem%2Did}{?%24expand,%24select}"
  def versions
    VersionsRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ListItem)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ListItem)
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
  def patch(body : ListItem, request_configuration : RequestConfiguration? = nil) : Channel(ListItem)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ListItem)
  end

  private def to_patch_request_information(body : ListItem, request_configuration : RequestConfiguration?) : RequestInfo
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
    ListItemIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
