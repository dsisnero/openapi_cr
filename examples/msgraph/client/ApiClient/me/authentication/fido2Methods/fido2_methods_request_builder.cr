require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../users/item/authentication/fido2Methods/item/fido2_authentication_method_id_item_request_builder"


class Fido2MethodsRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/authentication/fido2Methods{?%24expand,%24orderby,%24select}"
  def [](fido2AuthenticationMethod_id : String) : Fido2AuthenticationMethodIdItemRequestBuilder
    Fido2AuthenticationMethodIdItemRequestBuilder.new(
      @path_parameters.merge({"fido2AuthenticationMethod_id" => fido2AuthenticationMethod_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Fido2AuthenticationMethodCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Fido2AuthenticationMethodCollectionResponse)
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
    Fido2MethodsRequestBuilder.new(raw_url, @request_adapter)
  end
end
