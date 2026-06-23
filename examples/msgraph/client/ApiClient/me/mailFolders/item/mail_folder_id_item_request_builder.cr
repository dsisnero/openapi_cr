require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/mailFolders/item/childFolders/child_folders_request_builder"
require "./../../../users/item/mailFolders/item/messageRules/message_rules_request_builder"
require "./../../../users/item/messages/messages_request_builder"
require "./../../../users/item/messages/item/microsoftGraphCopy/microsoft_graph_copy_request_builder"
require "./../../../users/item/messages/item/microsoftGraphMove/microsoft_graph_move_request_builder"
require "./../../../users/item/messages/item/multiValueExtendedProperties/multi_value_extended_properties_request_builder"
require "./../../../users/item/messages/item/singleValueExtendedProperties/single_value_extended_properties_request_builder"


class MailFolderIdItemRequestBuilder < BaseRequestBuilder
  def child_folders
    ChildFoldersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def message_rules
    MessageRulesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def messages
    MessagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_copy
    MicrosoftGraphCopyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_move
    MicrosoftGraphMoveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def multi_value_extended_properties
    MultiValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def single_value_extended_properties
    SingleValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/mailFolders/{mailFolder%2Did}{?%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(MailFolder)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, MailFolder)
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
  def patch(body : MailFolder, request_configuration : RequestConfiguration? = nil) : Channel(MailFolder)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, MailFolder)
  end

  private def to_patch_request_information(body : MailFolder, request_configuration : RequestConfiguration?) : RequestInfo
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
    MailFolderIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
