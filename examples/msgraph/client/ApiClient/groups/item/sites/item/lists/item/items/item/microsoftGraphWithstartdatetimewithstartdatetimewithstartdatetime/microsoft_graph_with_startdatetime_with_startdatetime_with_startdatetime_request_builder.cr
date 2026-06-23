require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../../Models/base_collection_pagination_count_response"


class MicrosoftGraphWithStartdatetimeWithStartdatetimeWithStartdatetimeRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}/items/{listItem%2Did}/microsoft.graph.getActivitiesByInterval(startDateTime='{startDateTime}',endDateTime='{endDateTime}',interval='{interval}'){?%24orderby,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(BaseCollectionPaginationCountResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, BaseCollectionPaginationCountResponse)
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
    MicrosoftGraphWithStartdatetimeWithStartdatetimeWithStartdatetimeRequestBuilder.new(raw_url, @request_adapter)
  end
end
