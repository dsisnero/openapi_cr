require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./authenticationContextClassReferences/authentication_context_class_references_request_builder"
require "./namedLocations/named_locations_request_builder"
require "./../../policies/policies_request_builder"
require "./templates/templates_request_builder"


class ConditionalAccessRequestBuilder < BaseRequestBuilder
  def authentication_context_class_references
    AuthenticationContextClassReferencesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def named_locations
    NamedLocationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def policies
    PoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def templates
    TemplatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identity/conditionalAccess{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ConditionalAccessRoot)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ConditionalAccessRoot)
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
  def patch(body : ConditionalAccessRoot, request_configuration : RequestConfiguration? = nil) : Channel(ConditionalAccessRoot)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ConditionalAccessRoot)
  end

  private def to_patch_request_information(body : ConditionalAccessRoot, request_configuration : RequestConfiguration?) : RequestInfo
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
    ConditionalAccessRequestBuilder.new(raw_url, @request_adapter)
  end
end
