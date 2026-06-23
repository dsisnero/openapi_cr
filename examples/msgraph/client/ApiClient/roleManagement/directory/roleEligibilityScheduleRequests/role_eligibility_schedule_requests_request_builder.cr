require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../entitlementManagement/roleEligibilitySchedules/microsoftGraphWithon/microsoft_graph_with_on_request_builder"
require "./../../entitlementManagement/roleEligibilityScheduleRequests/item/unified_role_eligibility_schedule_request_id_item_request_builder"


class RoleEligibilityScheduleRequestsRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_on
    MicrosoftGraphWithOnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/roleManagement/directory/roleEligibilityScheduleRequests{?%24expand,%24orderby,%24select}"
  def [](unifiedRoleEligibilityScheduleRequest_id : String) : UnifiedRoleEligibilityScheduleRequestIdItemRequestBuilder
    UnifiedRoleEligibilityScheduleRequestIdItemRequestBuilder.new(
      @path_parameters.merge({"unifiedRoleEligibilityScheduleRequest_id" => unifiedRoleEligibilityScheduleRequest_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(UnifiedRoleEligibilityScheduleRequestCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, UnifiedRoleEligibilityScheduleRequestCollectionResponse)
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
  def post(body : UnifiedRoleEligibilityScheduleRequest, request_configuration : RequestConfiguration? = nil) : Channel(UnifiedRoleEligibilityScheduleRequest)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, UnifiedRoleEligibilityScheduleRequest)
  end

  private def to_post_request_information(body : UnifiedRoleEligibilityScheduleRequest, request_configuration : RequestConfiguration?) : RequestInfo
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
    RoleEligibilityScheduleRequestsRequestBuilder.new(raw_url, @request_adapter)
  end
end
