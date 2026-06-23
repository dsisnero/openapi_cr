require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./apiConnectors/api_connectors_request_builder"
require "./b2xUserFlows/b2x_user_flows_request_builder"
require "./conditionalAccess/conditional_access_request_builder"
require "./../identityProviders/identity_providers_request_builder"
require "./userFlowAttributes/user_flow_attributes_request_builder"


class IdentityRequestBuilder < BaseRequestBuilder
  def api_connectors
    ApiConnectorsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def b2x_user_flows
    B2xUserFlowsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def conditional_access
    ConditionalAccessRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def identity_providers
    IdentityProvidersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identity{?%24expand,%24select}"
  def user_flow_attributes
    UserFlowAttributesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(IdentityContainer)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, IdentityContainer)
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
  def patch(body : IdentityContainer, request_configuration : RequestConfiguration? = nil) : Channel(IdentityContainer)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, IdentityContainer)
  end

  private def to_patch_request_information(body : IdentityContainer, request_configuration : RequestConfiguration?) : RequestInfo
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
    IdentityRequestBuilder.new(raw_url, @request_adapter)
  end
end
