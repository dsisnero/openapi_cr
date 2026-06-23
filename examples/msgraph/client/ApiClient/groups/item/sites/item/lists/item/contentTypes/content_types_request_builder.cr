require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../../../../../sites/item/lists/item/contentTypes/microsoftGraphAddcopy/microsoft_graph_add_copy_request_builder"
require "./../../../../../../../sites/item/lists/item/contentTypes/microsoftGraphAddcopyfromcontenttypehub/microsoft_graph_add_copy_from_content_type_hub_request_builder"
require "./../../../../../../../sites/item/lists/item/contentTypes/microsoftGraphGetcompatiblehubcontenttypes/microsoft_graph_get_compatible_hub_content_types_request_builder"
require "./../../../../../../../sites/item/lists/item/contentTypes/item/content_type_id_item_request_builder"


class ContentTypesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_copy
    MicrosoftGraphAddCopyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_copy_from_content_type_hub
    MicrosoftGraphAddCopyFromContentTypeHubRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_compatible_hub_content_types
    MicrosoftGraphGetCompatibleHubContentTypesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}/contentTypes{?%24expand,%24orderby,%24select}"
  def [](contentType_id : String) : ContentTypeIdItemRequestBuilder
    ContentTypeIdItemRequestBuilder.new(
      @path_parameters.merge({"contentType_id" => contentType_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ContentTypeCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ContentTypeCollectionResponse)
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
  def post(body : ContentType, request_configuration : RequestConfiguration? = nil) : Channel(ContentType)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, ContentType)
  end

  private def to_post_request_information(body : ContentType, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "POST",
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
    ContentTypesRequestBuilder.new(raw_url, @request_adapter)
  end
end
