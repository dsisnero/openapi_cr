require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/microsoftGraphShare/microsoft_graph_share_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/offerShiftRequests/offer_shift_requests_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/openShiftChangeRequests/open_shift_change_requests_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/openShifts/open_shifts_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/schedulingGroups/scheduling_groups_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/shifts/shifts_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/swapShiftsChangeRequests/swap_shifts_change_requests_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/timeOffReasons/time_off_reasons_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/timeOffRequests/time_off_requests_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/timesOff/times_off_request_builder"


class ScheduleRequestBuilder < BaseRequestBuilder
  def microsoft_graph_share
    MicrosoftGraphShareRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def offer_shift_requests
    OfferShiftRequestsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def open_shift_change_requests
    OpenShiftChangeRequestsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def open_shifts
    OpenShiftsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def scheduling_groups
    SchedulingGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def shifts
    ShiftsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def swap_shifts_change_requests
    SwapShiftsChangeRequestsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def time_off_reasons
    TimeOffReasonsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def time_off_requests
    TimeOffRequestsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def times_off
    TimesOffRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/joinedTeams/{team%2Did}/schedule{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Schedule)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Schedule)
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
  def put(body : Schedule, request_configuration : RequestConfiguration? = nil) : Channel(Schedule)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_put_request_information(body, request_configuration)
    @request_adapter.send(request_info, Schedule)
  end

  private def to_put_request_information(body : Schedule, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "PUT",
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
    ScheduleRequestBuilder.new(raw_url, @request_adapter)
  end
end
