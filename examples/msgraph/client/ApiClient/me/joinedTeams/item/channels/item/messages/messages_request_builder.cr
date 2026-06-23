require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./../../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../../../../users/item/joinedTeams/item/microsoftGraphArchive/microsoft_graph_archive_request_builder"
require "./../../../../../../admin/serviceAnnouncement/messages/microsoftGraphFavorite/microsoft_graph_favorite_request_builder"
require "./../../../../../../admin/serviceAnnouncement/messages/microsoftGraphMarkread/microsoft_graph_mark_read_request_builder"
require "./../../../../../../admin/serviceAnnouncement/messages/microsoftGraphMarkunread/microsoft_graph_mark_unread_request_builder"
require "./../../../../../../users/item/joinedTeams/item/microsoftGraphUnarchive/microsoft_graph_unarchive_request_builder"
require "./../../../../../../admin/serviceAnnouncement/messages/microsoftGraphUnfavorite/microsoft_graph_unfavorite_request_builder"
require "./../../../../../../admin/serviceAnnouncement/messages/item/service_update_message_id_item_request_builder"


class MessagesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_delta
    MicrosoftGraphDeltaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/joinedTeams/{team%2Did}/channels/{channel%2Did}/messages{?%24expand,%24orderby,%24select}"
  def [](chatMessage_id : String) : ChatMessageIdItemRequestBuilder
    ChatMessageIdItemRequestBuilder.new(
      @path_parameters.merge({"chatMessage_id" => chatMessage_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ChatMessageCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ChatMessageCollectionResponse)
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
  def post(body : ChatMessage, request_configuration : RequestConfiguration? = nil) : Channel(ChatMessage)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, ChatMessage)
  end

  private def to_post_request_information(body : ChatMessage, request_configuration : RequestConfiguration?) : RequestInfo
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
    MessagesRequestBuilder.new(raw_url, @request_adapter)
  end
end
