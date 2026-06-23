require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../../noncustodialDataSources/item/dataSource/data_source_request_builder"
require "./../../../../noncustodialDataSources/item/lastIndexOperation/last_index_operation_request_builder"
require "./../../../../noncustodialDataSources/item/microsoftGraphSecurityApplyhold/microsoft_graph_security_apply_hold_request_builder"
require "./../../../../noncustodialDataSources/item/microsoftGraphSecurityRelease/microsoft_graph_security_release_request_builder"
require "./../../../../noncustodialDataSources/item/microsoftGraphSecurityRemovehold/microsoft_graph_security_remove_hold_request_builder"
require "./../../../../noncustodialDataSources/item/microsoftGraphSecurityUpdateindex/microsoft_graph_security_update_index_request_builder"


class EdiscoveryNoncustodialDataSourceIdItemRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/security/cases/ediscoveryCases/{ediscoveryCase%2Did}/searches/{ediscoverySearch%2Did}/noncustodialSources/{ediscoveryNoncustodialDataSource%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryNoncustodialDataSource)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EdiscoveryNoncustodialDataSource)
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
    EdiscoveryNoncustodialDataSourceIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
