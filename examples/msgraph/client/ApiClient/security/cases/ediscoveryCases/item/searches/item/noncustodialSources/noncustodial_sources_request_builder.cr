require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./item/ediscovery_noncustodial_data_source_id_item_request_builder"


class NoncustodialSourcesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/security/cases/ediscoveryCases/{ediscoveryCase%2Did}/searches/{ediscoverySearch%2Did}/noncustodialSources{?%24expand,%24orderby,%24select}"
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
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    NoncustodialSourcesRequestBuilder.new(raw_url, @request_adapter)
  end
end
