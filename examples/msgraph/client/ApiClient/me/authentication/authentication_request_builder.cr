require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./../../users/item/authentication/emailMethods/email_methods_request_builder"
require "./../../users/item/authentication/fido2Methods/fido2_methods_request_builder"
require "./../../users/item/authentication/methods/methods_request_builder"
require "./../../users/item/authentication/microsoftAuthenticatorMethods/microsoft_authenticator_methods_request_builder"
require "./../../users/item/onenote/operations/operations_request_builder"
require "./../../users/item/authentication/passwordMethods/password_methods_request_builder"
require "./../../users/item/authentication/phoneMethods/phone_methods_request_builder"
require "./../../users/item/authentication/softwareOathMethods/software_oath_methods_request_builder"
require "./../../users/item/authentication/temporaryAccessPassMethods/temporary_access_pass_methods_request_builder"
require "./../../users/item/authentication/windowsHelloForBusinessMethods/windows_hello_for_business_methods_request_builder"


class AuthenticationRequestBuilder < BaseRequestBuilder
  def email_methods
    EmailMethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def fido2_methods
    Fido2MethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def methods
    MethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_authenticator_methods
    MicrosoftAuthenticatorMethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def password_methods
    PasswordMethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def phone_methods
    PhoneMethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def software_oath_methods
    SoftwareOathMethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def temporary_access_pass_methods
    TemporaryAccessPassMethodsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/authentication{?%24expand,%24select}"
  def windows_hello_for_business_methods
    WindowsHelloForBusinessMethodsRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Authentication)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Authentication)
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
  def patch(body : Authentication, request_configuration : RequestConfiguration? = nil) : Channel(Authentication)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Authentication)
  end

  private def to_patch_request_information(body : Authentication, request_configuration : RequestConfiguration?) : RequestInfo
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
    AuthenticationRequestBuilder.new(raw_url, @request_adapter)
  end
end
