require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./item/microsoftGraphSecurityApplyhold/microsoft_graph_security_apply_hold_request_builder"
require "./item/microsoftGraphSecurityRemovehold/microsoft_graph_security_remove_hold_request_builder"
require "./../searches/item/noncustodialSources/item/ediscovery_noncustodial_data_source_id_item_request_builder"


class NoncustodialDataSourcesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_apply_hold
    MicrosoftGraphSecurityApplyHoldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_remove_hold
    MicrosoftGraphSecurityRemoveHoldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/security/cases/ediscoveryCases/{ediscoveryCase%2Did}/noncustodialDataSources{?%24expand,%24orderby,%24select}"
  def [](ediscoveryNoncustodialDataSource_id : String) : EdiscoveryNoncustodialDataSourceIdItemRequestBuilder
    EdiscoveryNoncustodialDataSourceIdItemRequestBuilder.new(
      @path_parameters.merge({"ediscoveryNoncustodialDataSource_id" => ediscoveryNoncustodialDataSource_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryNoncustodialDataSourceCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EdiscoveryNoncustodialDataSourceCollectionResponse)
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
  def post(body : EdiscoveryNoncustodialDataSource, request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryNoncustodialDataSource)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, EdiscoveryNoncustodialDataSource)
  end

  private def to_post_request_information(body : EdiscoveryNoncustodialDataSource, request_configuration : RequestConfiguration?) : RequestInfo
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
    NoncustodialDataSourcesRequestBuilder.new(raw_url, @request_adapter)
  end
end
