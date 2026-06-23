require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../users/item/todo/lists/item/tasks/microsoftGraphDelta/microsoft_graph_delta_request_builder"
require "./../users/microsoftGraphGetavailableextensionproperties/microsoft_graph_get_available_extension_properties_request_builder"
require "./../users/microsoftGraphGetbyids/microsoft_graph_get_by_ids_request_builder"
require "./../users/microsoftGraphValidateproperties/microsoft_graph_validate_properties_request_builder"
require "./item/service_principal_id_item_request_builder"


class ServicePrincipalsRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_delta
    MicrosoftGraphDeltaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_available_extension_properties
    MicrosoftGraphGetAvailableExtensionPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_by_ids
    MicrosoftGraphGetByIdsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_validate_properties
    MicrosoftGraphValidatePropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/servicePrincipals{?%24expand,%24orderby,%24select}"
  def [](servicePrincipal_id : String) : ServicePrincipalIdItemRequestBuilder
    ServicePrincipalIdItemRequestBuilder.new(
      @path_parameters.merge({"servicePrincipal_id" => servicePrincipal_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ServicePrincipalCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ServicePrincipalCollectionResponse)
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
  def post(body : ServicePrincipal, request_configuration : RequestConfiguration? = nil) : Channel(ServicePrincipal)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, ServicePrincipal)
  end

  private def to_post_request_information(body : ServicePrincipal, request_configuration : RequestConfiguration?) : RequestInfo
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
    ServicePrincipalsRequestBuilder.new(raw_url, @request_adapter)
  end
end
