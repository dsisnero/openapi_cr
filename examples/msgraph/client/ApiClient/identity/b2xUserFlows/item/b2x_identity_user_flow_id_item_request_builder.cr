require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../identityProviders/identity_providers_request_builder"
require "./languages/languages_request_builder"
require "./userAttributeAssignments/user_attribute_assignments_request_builder"
require "./userFlowIdentityProviders/user_flow_identity_providers_request_builder"


class B2xIdentityUserFlowIdItemRequestBuilder < BaseRequestBuilder
  def identity_providers
    IdentityProvidersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def languages
    LanguagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identity/b2xUserFlows/{b2xIdentityUserFlow%2Did}{?%24expand,%24select}"
  def user_attribute_assignments
    UserAttributeAssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def user_flow_identity_providers
    UserFlowIdentityProvidersRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(B2xIdentityUserFlow)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, B2xIdentityUserFlow)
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
  def patch(body : B2xIdentityUserFlow, request_configuration : RequestConfiguration? = nil) : Channel(B2xIdentityUserFlow)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, B2xIdentityUserFlow)
  end

  private def to_patch_request_information(body : B2xIdentityUserFlow, request_configuration : RequestConfiguration?) : RequestInfo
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
    B2xIdentityUserFlowIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
