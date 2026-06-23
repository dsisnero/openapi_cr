require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./../../noncustodialDataSources/item/lastIndexOperation/last_index_operation_request_builder"
require "./microsoftGraphSecurityActivate/microsoft_graph_security_activate_request_builder"
require "./../../noncustodialDataSources/item/microsoftGraphSecurityApplyhold/microsoft_graph_security_apply_hold_request_builder"
require "./../../noncustodialDataSources/item/microsoftGraphSecurityRelease/microsoft_graph_security_release_request_builder"
require "./../../noncustodialDataSources/item/microsoftGraphSecurityRemovehold/microsoft_graph_security_remove_hold_request_builder"
require "./../../noncustodialDataSources/item/microsoftGraphSecurityUpdateindex/microsoft_graph_security_update_index_request_builder"
require "./siteSources/site_sources_request_builder"
require "./unifiedGroupSources/unified_group_sources_request_builder"
require "./userSources/user_sources_request_builder"


class EdiscoveryCustodianIdItemRequestBuilder < BaseRequestBuilder
  def last_index_operation
    LastIndexOperationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_activate
    MicrosoftGraphSecurityActivateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_apply_hold
    MicrosoftGraphSecurityApplyHoldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_release
    MicrosoftGraphSecurityReleaseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_remove_hold
    MicrosoftGraphSecurityRemoveHoldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_update_index
    MicrosoftGraphSecurityUpdateIndexRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def site_sources
    SiteSourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def unified_group_sources
    UnifiedGroupSourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/security/cases/ediscoveryCases/{ediscoveryCase%2Did}/custodians/{ediscoveryCustodian%2Did}{?%24expand,%24select}"
  def user_sources
    UserSourcesRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryCustodian)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EdiscoveryCustodian)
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
  def patch(body : EdiscoveryCustodian, request_configuration : RequestConfiguration? = nil) : Channel(EdiscoveryCustodian)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, EdiscoveryCustodian)
  end

  private def to_patch_request_information(body : EdiscoveryCustodian, request_configuration : RequestConfiguration?) : RequestInfo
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
    EdiscoveryCustodianIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
