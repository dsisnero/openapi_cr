require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../../../users/item/onenote/sections/item/microsoftGraphCopytonotebook/microsoft_graph_copy_to_notebook_request_builder"
require "./../../../../../../../../../../../users/item/onenote/sections/item/microsoftGraphCopytosectiongroup/microsoft_graph_copy_to_section_group_request_builder"
require "./../../../../../../../../../../../users/item/onenote/sections/item/pages/pages_request_builder"
require "./../../../../../../../../../../../users/item/onenote/sections/item/parentNotebook/parent_notebook_request_builder"
require "./../../../../../../../../../../../users/item/onenote/sections/item/parentSectionGroup/parent_section_group_request_builder"


class OnenoteSectionIdItemRequestBuilder < BaseRequestBuilder
  def microsoft_graph_copy_to_notebook
    MicrosoftGraphCopyToNotebookRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_copy_to_section_group
    MicrosoftGraphCopyToSectionGroupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def pages
    PagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def parent_notebook
    ParentNotebookRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def parent_section_group
    ParentSectionGroupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/onenote/notebooks/{notebook%2Did}/sectionGroups/{sectionGroup%2Did}/sections/{onenoteSection%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(OnenoteSection)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, OnenoteSection)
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
  def patch(body : OnenoteSection, request_configuration : RequestConfiguration? = nil) : Channel(OnenoteSection)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, OnenoteSection)
  end

  private def to_patch_request_information(body : OnenoteSection, request_configuration : RequestConfiguration?) : RequestInfo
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
    OnenoteSectionIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
