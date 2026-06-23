require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../../users/item/onenote/notebooks/notebooks_request_builder"
require "./../../../../../users/item/onenote/operations/operations_request_builder"
require "./../../../../../users/item/onenote/sections/item/pages/pages_request_builder"
require "./../../../../../users/item/onenote/resources/resources_request_builder"
require "./../../../../../users/item/onenote/sectionGroups/item/sectionGroups/section_groups_request_builder"
require "./../../../../../users/item/onenote/sections/sections_request_builder"


class OnenoteRequestBuilder < BaseRequestBuilder
  def notebooks
    NotebooksRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def pages
    PagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def resources
    ResourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def section_groups
    SectionGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def sections
    SectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/onenote{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Onenote)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Onenote)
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
  def patch(body : Onenote, request_configuration : RequestConfiguration? = nil) : Channel(Onenote)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Onenote)
  end

  private def to_patch_request_information(body : Onenote, request_configuration : RequestConfiguration?) : RequestInfo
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
    OnenoteRequestBuilder.new(raw_url, @request_adapter)
  end
end
