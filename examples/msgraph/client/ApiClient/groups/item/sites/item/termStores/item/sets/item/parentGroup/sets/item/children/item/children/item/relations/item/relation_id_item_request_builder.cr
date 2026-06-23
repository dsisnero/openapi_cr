require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../../../../../../../../../sites/item/termStores/item/sets/item/terms/item/relations/item/fromTerm/from_term_request_builder"
require "./../../../../../../../../../../../../../../../../../sites/item/termStores/item/sets/item/terms/item/set/set_request_builder"
require "./../../../../../../../../../../../../../../../../../sites/item/termStores/item/sets/item/terms/item/relations/item/toTerm/to_term_request_builder"


class RelationIdItemRequestBuilder < BaseRequestBuilder
  def from_term
    FromTermRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def set
    SetRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def to_term
    ToTermRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/termStores/{store%2Did}/sets/{set%2Did}/parentGroup/sets/{set%2Did1}/children/{term%2Did}/children/{term%2Did1}/relations/{relation%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Relation)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Relation)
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
  def patch(body : Relation, request_configuration : RequestConfiguration? = nil) : Channel(Relation)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Relation)
  end

  private def to_patch_request_information(body : Relation, request_configuration : RequestConfiguration?) : RequestInfo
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
    RelationIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
