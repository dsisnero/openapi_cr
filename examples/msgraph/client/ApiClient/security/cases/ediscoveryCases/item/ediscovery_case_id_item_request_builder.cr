require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./custodians/custodians_request_builder"
require "./microsoftGraphSecurityClose/microsoft_graph_security_close_request_builder"
require "./microsoftGraphSecurityReopen/microsoft_graph_security_reopen_request_builder"
require "./noncustodialDataSources/noncustodial_data_sources_request_builder"
require "./../../../../users/item/onenote/operations/operations_request_builder"
require "./reviewSets/review_sets_request_builder"
require "./searches/searches_request_builder"
require "./../../../../users/item/settings/settings_request_builder"
require "./../../../../users/item/joinedTeams/item/tags/tags_request_builder"


class EdiscoveryCaseIdItemRequestBuilder < BaseRequestBuilder
  def custodians
    CustodiansRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_close
    MicrosoftGraphSecurityCloseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_reopen
    MicrosoftGraphSecurityReopenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def noncustodial_data_sources
    NoncustodialDataSourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def review_sets
    ReviewSetsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def searches
    SearchesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def settings
    SettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def tags
    TagsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/security/cases/ediscoveryCases/{ediscoveryCase%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryCase)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EdiscoveryCase)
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
  def patch(body : EdiscoveryCase, request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryCase)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, EdiscoveryCase)
  end

  private def to_patch_request_information(body : EdiscoveryCase, request_configuration : RequestConfiguration?) : RequestInfo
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
    EdiscoveryCaseIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
