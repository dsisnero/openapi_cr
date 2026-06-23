require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../sites/item/lists/item/items/item/analytics/analytics_request_builder"
require "./../../../../sites/item/lists/item/contentTypes/item/columns/columns_request_builder"
require "./../../../../sites/item/lists/item/contentTypes/content_types_request_builder"
require "./../../../../users/item/drive/drive_request_builder"
require "./../../../../users/item/drives/drives_request_builder"
require "./../../../../sites/item/externalColumns/external_columns_request_builder"
require "./../../../../sites/item/lists/item/items/items_request_builder"
require "./../../../../users/item/todo/lists/lists_request_builder"
require "./../../../../sites/item/microsoftGraphGetactivitiesbyinterval/microsoft_graph_get_activities_by_interval_request_builder"
require "./../../../../sites/item/microsoftGraphWithlistid/microsoft_graph_with_listid_request_builder"
require "./../../../../sites/item/microsoftGraphWithpath/microsoft_graph_with_path_request_builder"
require "./../../../../sites/item/microsoftGraphWithstartdatetimewithstartdatetimewithstartdatetime/microsoft_graph_with_startdatetime_with_startdatetime_with_startdatetime_request_builder"
require "./../../../../users/item/onenote/onenote_request_builder"
require "./../../../../users/item/onenote/operations/operations_request_builder"
require "./../../../../sites/item/permissions/permissions_request_builder"
require "./../../../../sites/item/sites/sites_request_builder"
require "./../../../../sites/item/termStore/term_store_request_builder"
require "./../../../../sites/item/termStores/term_stores_request_builder"


class SiteIdItemRequestBuilder < BaseRequestBuilder
  def analytics
    AnalyticsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def columns
    ColumnsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def content_types
    ContentTypesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drive
    DriveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drives
    DrivesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def external_columns
    ExternalColumnsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def items
    ItemsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def lists
    ListsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_activities_by_interval
    MicrosoftGraphGetActivitiesByIntervalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_listid
    MicrosoftGraphWithListidRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_path
    MicrosoftGraphWithPathRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_startdatetime_with_startdatetime_with_startdatetime
    MicrosoftGraphWithStartdatetimeWithStartdatetimeWithStartdatetimeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def onenote
    OnenoteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def permissions
    PermissionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def sites
    SitesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def term_store
    TermStoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def term_stores
    TermStoresRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Site)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Site)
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
  def patch(body : Site, request_configuration : RequestConfiguration? = nil) : Channel(Site)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Site)
  end

  private def to_patch_request_information(body : Site, request_configuration : RequestConfiguration?) : RequestInfo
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
    SiteIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
