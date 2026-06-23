require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./item/subscribed_sku_id_item_request_builder"


class SubscribedSkusRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/subscribedSkus{?%24orderby,%24select}"
  def [](subscribedSku_id : String) : SubscribedSkuIdItemRequestBuilder
    SubscribedSkuIdItemRequestBuilder.new(
      @path_parameters.merge({"subscribedSku_id" => subscribedSku_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(SubscribedSkuCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, SubscribedSkuCollectionResponse)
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
  def post(body : SubscribedSku, request_configuration : RequestConfiguration? = nil) : Channel(SubscribedSku)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, SubscribedSku)
  end

  private def to_post_request_information(body : SubscribedSku, request_configuration : RequestConfiguration?) : RequestInfo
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
    SubscribedSkusRequestBuilder.new(raw_url, @request_adapter)
  end
end
