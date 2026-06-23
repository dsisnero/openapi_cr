require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../../../../../../users/item/messages/item/multiValueExtendedProperties/multi_value_extended_properties_request_builder"
require "./../../../../../../../users/item/photo/photo_request_builder"
require "./../../../../../../../users/item/messages/item/singleValueExtendedProperties/single_value_extended_properties_request_builder"


class ContactIdItemRequestBuilder < BaseRequestBuilder
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def multi_value_extended_properties
    MultiValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def photo
    PhotoRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def single_value_extended_properties
    SingleValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/contactFolders/{contactFolder%2Did}/childFolders/{contactFolder%2Did1}/contacts/{contact%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Contact)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Contact)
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
  def patch(body : Contact, request_configuration : RequestConfiguration? = nil) : Channel(Contact)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Contact)
  end

  private def to_patch_request_information(body : Contact, request_configuration : RequestConfiguration?) : RequestInfo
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
    ContactIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
