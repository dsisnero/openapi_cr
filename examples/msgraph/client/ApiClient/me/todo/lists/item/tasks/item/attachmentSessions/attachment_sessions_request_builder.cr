require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/attachmentSessions/item/attachment_session_id_item_request_builder"


class AttachmentSessionsRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/todo/lists/{todoTaskList%2Did}/tasks/{todoTask%2Did}/attachmentSessions{?%24orderby,%24select}"
  def [](attachmentSession_id : String) : AttachmentSessionIdItemRequestBuilder
    AttachmentSessionIdItemRequestBuilder.new(
      @path_parameters.merge({"attachmentSession_id" => attachmentSession_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(AttachmentSessionCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, AttachmentSessionCollectionResponse)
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
    AttachmentSessionsRequestBuilder.new(raw_url, @request_adapter)
  end
end
