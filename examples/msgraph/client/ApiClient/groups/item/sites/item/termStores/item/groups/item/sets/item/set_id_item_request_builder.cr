require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../../sites/item/termStores/item/sets/item/terms/item/children/children_request_builder"
require "./../../../../../../../../../../sites/item/termStores/item/sets/item/parentGroup/parent_group_request_builder"
require "./../../../../../../../../../../sites/item/termStores/item/sets/item/terms/item/relations/relations_request_builder"
require "./../../../../../../../../../../sites/item/termStores/item/sets/item/terms/terms_request_builder"


class SetIdItemRequestBuilder < BaseRequestBuilder
  def children
    ChildrenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def parent_group
    ParentGroupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def relations
    RelationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def terms
    TermsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/termStores/{store%2Did}/groups/{group%2Did1}/sets/{set%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Set)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Set)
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
  def patch(body : Set, request_configuration : RequestConfiguration? = nil) : Channel(Set)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Set)
  end

  private def to_patch_request_information(body : Set, request_configuration : RequestConfiguration?) : RequestInfo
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
    SetIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
