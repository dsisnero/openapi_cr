require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./microsoftGraphInstantiate/microsoft_graph_instantiate_request_builder"


class ApplicationTemplateIdItemRequestBuilder < BaseRequestBuilder
  def microsoft_graph_instantiate
    MicrosoftGraphInstantiateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/applicationTemplates/{applicationTemplate%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ApplicationTemplate)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ApplicationTemplate)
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
    ApplicationTemplateIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
