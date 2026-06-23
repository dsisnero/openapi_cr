require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./appointments/appointments_request_builder"
require "./../../../users/item/calendars/item/calendarView/calendar_view_request_builder"
require "./customQuestions/custom_questions_request_builder"
require "./customers/customers_request_builder"
require "./microsoftGraphGetstaffavailability/microsoft_graph_get_staff_availability_request_builder"
require "./microsoftGraphPublish/microsoft_graph_publish_request_builder"
require "./microsoftGraphUnpublish/microsoft_graph_unpublish_request_builder"
require "./services/services_request_builder"
require "./staffMembers/staff_members_request_builder"


class BookingBusinessIdItemRequestBuilder < BaseRequestBuilder
  def appointments
    AppointmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar_view
    CalendarViewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def custom_questions
    CustomQuestionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def customers
    CustomersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_staff_availability
    MicrosoftGraphGetStaffAvailabilityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_publish
    MicrosoftGraphPublishRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unpublish
    MicrosoftGraphUnpublishRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def services
    ServicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def staff_members
    StaffMembersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/solutions/bookingBusinesses/{bookingBusiness%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(BookingBusiness)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, BookingBusiness)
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
  def patch(body : BookingBusiness, request_configuration : RequestConfiguration? = nil) : Channel(BookingBusiness)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, BookingBusiness)
  end

  private def to_patch_request_information(body : BookingBusiness, request_configuration : RequestConfiguration?) : RequestInfo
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
    BookingBusinessIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
