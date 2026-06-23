require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/baseTypes/base_types_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/columnLinks/column_links_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/columnPositions/column_positions_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/columns/columns_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/microsoftGraphAssociatewithhubsites/microsoft_graph_associate_with_hub_sites_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/microsoftGraphCopytodefaultcontentlocation/microsoft_graph_copy_to_default_content_location_request_builder"
require "./../../../../../../../../sites/item/lists/item/contentTypes/item/microsoftGraphIspublished/microsoft_graph_is_published_request_builder"
require "./../../../../../../../../solutions/bookingBusinesses/item/microsoftGraphPublish/microsoft_graph_publish_request_builder"
require "./../../../../../../../../solutions/bookingBusinesses/item/microsoftGraphUnpublish/microsoft_graph_unpublish_request_builder"


class ContentTypeIdItemRequestBuilder < BaseRequestBuilder
  def base
    BaseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def base_types
    BaseTypesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def column_links
    ColumnLinksRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def column_positions
    ColumnPositionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def columns
    ColumnsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_associate_with_hub_sites
    MicrosoftGraphAssociateWithHubSitesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_copy_to_default_content_location
    MicrosoftGraphCopyToDefaultContentLocationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_published
    MicrosoftGraphIsPublishedRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_publish
    MicrosoftGraphPublishRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unpublish
    MicrosoftGraphUnpublishRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}/contentTypes/{contentType%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ContentType)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ContentType)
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
  def patch(body : ContentType, request_configuration : RequestConfiguration? = nil) : Channel(ContentType)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ContentType)
  end

  private def to_patch_request_information(body : ContentType, request_configuration : RequestConfiguration?) : RequestInfo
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
    ContentTypeIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
