require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../../users/item/calendars/item/calendarPermissions/calendar_permissions_request_builder"
require "./../../../../../users/item/calendars/item/calendarView/calendar_view_request_builder"
require "./../../../../../users/item/events/events_request_builder"
require "./../../../../../users/item/calendars/item/microsoftGraphGetschedule/microsoft_graph_get_schedule_request_builder"
require "./../../../../../users/item/calendars/item/microsoftGraphWithuser/microsoft_graph_with_user_request_builder"
require "./../../../../../users/item/messages/item/multiValueExtendedProperties/multi_value_extended_properties_request_builder"
require "./../../../../../users/item/messages/item/singleValueExtendedProperties/single_value_extended_properties_request_builder"


class CalendarIdItemRequestBuilder < BaseRequestBuilder
  def calendar_permissions
    CalendarPermissionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar_view
    CalendarViewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def events
    EventsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_schedule
    MicrosoftGraphGetScheduleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_user
    MicrosoftGraphWithUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def multi_value_extended_properties
    MultiValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def single_value_extended_properties
    SingleValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/calendarGroups/{calendarGroup%2Did}/calendars/{calendar%2Did}{?%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Calendar)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Calendar)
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
  def patch(body : Calendar, request_configuration : RequestConfiguration? = nil) : Channel(Calendar)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Calendar)
  end

  private def to_patch_request_information(body : Calendar, request_configuration : RequestConfiguration?) : RequestInfo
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
    CalendarIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
