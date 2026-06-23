require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/attachments/attachments_request_builder"
require "./../../../../../../../users/item/events/item/instances/item/calendar/calendar_request_builder"
require "./../../../../../../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../../../../../../users/item/events/item/instances/instances_request_builder"
require "./../../../../../../../users/item/events/item/microsoftGraphAccept/microsoft_graph_accept_request_builder"
require "./../../../../../../../users/item/events/item/microsoftGraphCancel/microsoft_graph_cancel_request_builder"
require "./../../../../../../../users/item/events/item/microsoftGraphDecline/microsoft_graph_decline_request_builder"
require "./../../../../../../../users/item/events/item/microsoftGraphDismissreminder/microsoft_graph_dismiss_reminder_request_builder"
require "./../../../../../../../users/item/messages/item/microsoftGraphForward/microsoft_graph_forward_request_builder"
require "./../../../../../../../users/item/events/item/microsoftGraphSnoozereminder/microsoft_graph_snooze_reminder_request_builder"
require "./../../../../../../../users/item/events/item/microsoftGraphTentativelyaccept/microsoft_graph_tentatively_accept_request_builder"
require "./../../../../../../../users/item/messages/item/multiValueExtendedProperties/multi_value_extended_properties_request_builder"
require "./../../../../../../../users/item/messages/item/singleValueExtendedProperties/single_value_extended_properties_request_builder"


class EventIdItemRequestBuilder < BaseRequestBuilder
  def attachments
    AttachmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar
    CalendarRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def instances
    InstancesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_accept
    MicrosoftGraphAcceptRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cancel
    MicrosoftGraphCancelRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_decline
    MicrosoftGraphDeclineRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dismiss_reminder
    MicrosoftGraphDismissReminderRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_forward
    MicrosoftGraphForwardRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_snooze_reminder
    MicrosoftGraphSnoozeReminderRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_tentatively_accept
    MicrosoftGraphTentativelyAcceptRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def multi_value_extended_properties
    MultiValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def single_value_extended_properties
    SingleValueExtendedPropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/calendarGroups/{calendarGroup%2Did}/calendars/{calendar%2Did}/events/{event%2Did}{?%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Event)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Event)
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
  def patch(body : Event, request_configuration : RequestConfiguration? = nil) : Channel(Event)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Event)
  end

  private def to_patch_request_information(body : Event, request_configuration : RequestConfiguration?) : RequestInfo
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
    EventIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
