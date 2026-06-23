require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/attachments/attachments_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphCopy/microsoft_graph_copy_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphCreateforward/microsoft_graph_create_forward_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphCreatereply/microsoft_graph_create_reply_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphCreatereplyall/microsoft_graph_create_reply_all_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphForward/microsoft_graph_forward_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphMove/microsoft_graph_move_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphReply/microsoft_graph_reply_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphReplyall/microsoft_graph_reply_all_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphSend/microsoft_graph_send_request_builder"
require "./../../../../../../../users/item/messages/item/multiValueExtendedProperties/multi_value_extended_properties_request_builder"
require "./../../../../../../../users/item/messages/item/singleValueExtendedProperties/single_value_extended_properties_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/attachments/item/Value/value_request_builder"


class MessageIdItemRequestBuilder < BaseRequestBuilder
  def attachments
    AttachmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_copy
    MicrosoftGraphCopyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_create_forward
    MicrosoftGraphCreateForwardRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_create_reply
    MicrosoftGraphCreateReplyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_create_reply_all
    MicrosoftGraphCreateReplyAllRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_forward
    MicrosoftGraphForwardRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_move
    MicrosoftGraphMoveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reply
    MicrosoftGraphReplyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reply_all
    MicrosoftGraphReplyAllRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_send
    MicrosoftGraphSendRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def multi_value_extended_properties
    MultiValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def single_value_extended_properties
    SingleValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/mailFolders/{mailFolder%2Did}/childFolders/{mailFolder%2Did1}/messages/{message%2Did}{?%24expand,%24select}"
  def value
    ValueRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Message)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Message)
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
  def patch(body : Message, request_configuration : RequestConfiguration? = nil) : Channel(Message)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Message)
  end

  private def to_patch_request_information(body : Message, request_configuration : RequestConfiguration?) : RequestInfo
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
    MessageIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
