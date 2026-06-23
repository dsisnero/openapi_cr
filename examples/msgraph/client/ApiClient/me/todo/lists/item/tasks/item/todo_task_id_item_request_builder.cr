require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./../../../../../../users/item/todo/lists/item/tasks/item/attachmentSessions/attachment_sessions_request_builder"
require "./../../../../../../users/item/todo/lists/item/tasks/item/attachments/attachments_request_builder"
require "./../../../../../../users/item/todo/lists/item/tasks/item/checklistItems/checklist_items_request_builder"
require "./../../../../../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../../../../../users/item/todo/lists/item/tasks/item/linkedResources/linked_resources_request_builder"


class TodoTaskIdItemRequestBuilder < BaseRequestBuilder
  def attachment_sessions
    AttachmentSessionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def attachments
    AttachmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def checklist_items
    ChecklistItemsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def linked_resources
    LinkedResourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/todo/lists/{todoTaskList%2Did}/tasks/{todoTask%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(TodoTask)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, TodoTask)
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
  def patch(body : TodoTask, request_configuration : RequestConfiguration? = nil) : Channel(TodoTask)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, TodoTask)
  end

  private def to_patch_request_information(body : TodoTask, request_configuration : RequestConfiguration?) : RequestInfo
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
    TodoTaskIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
