require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/teamwork/installedApps/installed_apps_request_builder"
require "./../../../users/item/chats/item/lastMessagePreview/last_message_preview_request_builder"
require "./../../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./../../../users/item/messages/messages_request_builder"
require "./../../../users/item/chats/item/microsoftGraphHideforuser/microsoft_graph_hide_for_user_request_builder"
require "./../../../users/item/chats/item/microsoftGraphMarkchatreadforuser/microsoft_graph_mark_chat_read_for_user_request_builder"
require "./../../../users/item/chats/item/microsoftGraphMarkchatunreadforuser/microsoft_graph_mark_chat_unread_for_user_request_builder"
require "./../../../users/item/teamwork/microsoftGraphSendactivitynotification/microsoft_graph_send_activity_notification_request_builder"
require "./../../../users/item/chats/item/microsoftGraphUnhideforuser/microsoft_graph_unhide_for_user_request_builder"
require "./../../../users/item/chats/item/pinnedMessages/pinned_messages_request_builder"
require "./../../../users/item/joinedTeams/item/primaryChannel/tabs/tabs_request_builder"


class ChatIdItemRequestBuilder < BaseRequestBuilder
  def installed_apps
    InstalledAppsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def last_message_preview
    LastMessagePreviewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def members
    MembersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def messages
    MessagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hide_for_user
    MicrosoftGraphHideForUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mark_chat_read_for_user
    MicrosoftGraphMarkChatReadForUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mark_chat_unread_for_user
    MicrosoftGraphMarkChatUnreadForUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_send_activity_notification
    MicrosoftGraphSendActivityNotificationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unhide_for_user
    MicrosoftGraphUnhideForUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def pinned_messages
    PinnedMessagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def tabs
    TabsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/chats/{chat%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Chat)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Chat)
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
  def patch(body : Chat, request_configuration : RequestConfiguration? = nil) : Channel(Chat)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Chat)
  end

  private def to_patch_request_information(body : Chat, request_configuration : RequestConfiguration?) : RequestInfo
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
    ChatIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
