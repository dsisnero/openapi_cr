require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../../../../../users/item/todo/lists/item/tasks/item/attachmentSessions/item/content/content_request_builder"
require "./../../../../../../../../../../../../../users/item/onenote/sections/item/pages/item/microsoftGraphCopytosection/microsoft_graph_copy_to_section_request_builder"
require "./../../../../../../../../../../../../../users/item/onenote/sections/item/pages/item/microsoftGraphOnenotepatchcontent/microsoft_graph_onenote_patch_content_request_builder"
require "./../../../../../../../../../../../../../users/item/onenote/sections/item/pages/item/microsoftGraphPreview/microsoft_graph_preview_request_builder"
require "./../../../../../../../../../../../../../users/item/onenote/sections/item/parentNotebook/parent_notebook_request_builder"
require "./../../../../../../../../../../../../../users/item/onenote/sections/item/pages/item/parentSection/parent_section_request_builder"


class OnenotePageIdItemRequestBuilder < BaseRequestBuilder
  def content
    ContentRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_copy_to_section
    MicrosoftGraphCopyToSectionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_onenote_patch_content
    MicrosoftGraphOnenotePatchContentRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_preview
    MicrosoftGraphPreviewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def parent_notebook
    ParentNotebookRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def parent_section
    ParentSectionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/onenote/notebooks/{notebook%2Did}/sectionGroups/{sectionGroup%2Did}/sections/{onenoteSection%2Did}/pages/{onenotePage%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(OnenotePage)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, OnenotePage)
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
  def patch(body : OnenotePage, request_configuration : RequestConfiguration? = nil) : Channel(OnenotePage)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, OnenotePage)
  end

  private def to_patch_request_information(body : OnenotePage, request_configuration : RequestConfiguration?) : RequestInfo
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
    OnenotePageIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
