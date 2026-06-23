require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../../../../../../users/item/todo/lists/item/tasks/microsoftGraphDelta/microsoft_graph_delta_request_builder"
require "./../../../../../../../../users/item/joinedTeams/item/primaryChannel/messages/item/replies/item/chat_message_id1_item_request_builder"


class RepliesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/comments/{workbookComment%2Did}/replies{?%24expand,%24orderby,%24select}"
  def [](workbookCommentReply_id : String) : WorkbookCommentReplyIdItemRequestBuilder
    WorkbookCommentReplyIdItemRequestBuilder.new(
      @path_parameters.merge({"workbookCommentReply_id" => workbookCommentReply_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookCommentReplyCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookCommentReplyCollectionResponse)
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
  def post(body : WorkbookCommentReply, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookCommentReply)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookCommentReply)
  end

  private def to_post_request_information(body : WorkbookCommentReply, request_configuration : RequestConfiguration?) : RequestInfo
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
    RepliesRequestBuilder.new(raw_url, @request_adapter)
  end
end
