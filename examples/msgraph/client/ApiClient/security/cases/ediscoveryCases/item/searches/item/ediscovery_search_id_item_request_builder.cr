require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./addToReviewSetOperation/add_to_review_set_operation_request_builder"
require "./additionalSources/additional_sources_request_builder"
require "./custodianSources/custodian_sources_request_builder"
require "./lastEstimateStatisticsOperation/last_estimate_statistics_operation_request_builder"
require "./microsoftGraphSecurityEstimatestatistics/microsoft_graph_security_estimate_statistics_request_builder"
require "./microsoftGraphSecurityPurgedata/microsoft_graph_security_purge_data_request_builder"
require "./noncustodialSources/noncustodial_sources_request_builder"


class EdiscoverySearchIdItemRequestBuilder < BaseRequestBuilder
  def add_to_review_set_operation
    AddToReviewSetOperationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def additional_sources
    AdditionalSourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def custodian_sources
    CustodianSourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def last_estimate_statistics_operation
    LastEstimateStatisticsOperationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_estimate_statistics
    MicrosoftGraphSecurityEstimateStatisticsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_purge_data
    MicrosoftGraphSecurityPurgeDataRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def noncustodial_sources
    NoncustodialSourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/security/cases/ediscoveryCases/{ediscoveryCase%2Did}/searches/{ediscoverySearch%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EdiscoverySearch)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EdiscoverySearch)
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
  def patch(body : EdiscoverySearch, request_configuration : RequestConfiguration? = nil) : Channel(EdiscoverySearch)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, EdiscoverySearch)
  end

  private def to_patch_request_information(body : EdiscoverySearch, request_configuration : RequestConfiguration?) : RequestInfo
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
    EdiscoverySearchIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
