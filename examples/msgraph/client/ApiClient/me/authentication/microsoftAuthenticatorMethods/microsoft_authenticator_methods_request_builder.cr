require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../users/item/authentication/microsoftAuthenticatorMethods/item/microsoft_authenticator_authentication_method_id_item_request_builder"


class MicrosoftAuthenticatorMethodsRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/authentication/microsoftAuthenticatorMethods{?%24expand,%24orderby,%24select}"
  def [](microsoftAuthenticatorAuthenticationMethod_id : String) : MicrosoftAuthenticatorAuthenticationMethodIdItemRequestBuilder
    MicrosoftAuthenticatorAuthenticationMethodIdItemRequestBuilder.new(
      @path_parameters.merge({"microsoftAuthenticatorAuthenticationMethod_id" => microsoftAuthenticatorAuthenticationMethod_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(MicrosoftAuthenticatorAuthenticationMethodCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, MicrosoftAuthenticatorAuthenticationMethodCollectionResponse)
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
    MicrosoftAuthenticatorMethodsRequestBuilder.new(raw_url, @request_adapter)
  end
end
