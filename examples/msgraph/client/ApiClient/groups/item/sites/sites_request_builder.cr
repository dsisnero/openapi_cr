require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../users/item/joinedTeams/item/primaryChannel/members/microsoftGraphAdd/microsoft_graph_add_request_builder"
require "./../../../sites/microsoftGraphRemove/microsoft_graph_remove_request_builder"
require "./../../../users/item/followedSites/item/site_id_item_request_builder"


class SitesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add
    MicrosoftGraphAddRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remove
    MicrosoftGraphRemoveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites{?%24expand,%24orderby,%24select}"
  def [](site_id : String) : SiteIdItemRequestBuilder
    SiteIdItemRequestBuilder.new(
      @path_parameters.merge({"site_id" => site_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(SiteCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, SiteCollectionResponse)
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
    SitesRequestBuilder.new(raw_url, @request_adapter)
  end
end
