require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./../../../../../../../Models/base_collection_pagination_count_response"


class MicrosoftGraphGetAvailableExtensionPropertiesRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/identityGovernance/entitlementManagement/connectedOrganizations/{connectedOrganization%2Did}/externalSponsors/microsoft.graph.getAvailableExtensionProperties"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def post(body : JSON::Any, request_configuration : RequestConfiguration? = nil) : Channel(BaseCollectionPaginationCountResponse)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, BaseCollectionPaginationCountResponse)
  end

  private def to_post_request_information(body : JSON::Any, request_configuration : RequestConfiguration?) : RequestInfo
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
    MicrosoftGraphGetAvailableExtensionPropertiesRequestBuilder.new(raw_url, @request_adapter)
  end
end
