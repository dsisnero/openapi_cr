require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../../../../../../users/item/todo/lists/item/tasks/item/attachments/attachments_request_builder"
require "./../../../../../../../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../../../../../threads/item/posts/item/inReplyTo/in_reply_to_request_builder"
require "./../../../../../../../../users/item/messages/item/microsoftGraphForward/microsoft_graph_forward_request_builder"
require "./../../../../../../../../users/item/messages/item/microsoftGraphReply/microsoft_graph_reply_request_builder"
require "./../../../../../../../../users/item/messages/item/multiValueExtendedProperties/multi_value_extended_properties_request_builder"
require "./../../../../../../../../users/item/messages/item/singleValueExtendedProperties/single_value_extended_properties_request_builder"


class PostIdItemRequestBuilder < BaseRequestBuilder
  def attachments
    AttachmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def in_reply_to
    InReplyToRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_forward
    MicrosoftGraphForwardRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reply
    MicrosoftGraphReplyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def multi_value_extended_properties
    MultiValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def single_value_extended_properties
    SingleValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/conversations/{conversation%2Did}/threads/{conversationThread%2Did}/posts/{post%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Post)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Post)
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
    PostIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
