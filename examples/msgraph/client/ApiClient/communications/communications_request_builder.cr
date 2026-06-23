require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./callRecords/call_records_request_builder"
require "./calls/calls_request_builder"
require "./microsoftGraphGetpresencesbyuserid/microsoft_graph_get_presences_by_user_id_request_builder"
require "./../users/item/onlineMeetings/online_meetings_request_builder"
require "./presences/presences_request_builder"


class CommunicationsRequestBuilder < BaseRequestBuilder
  def call_records
    CallRecordsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calls
    CallsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_presences_by_user_id
    MicrosoftGraphGetPresencesByUserIdRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def online_meetings
    OnlineMeetingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def presences
    PresencesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/communications{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(CloudCommunications)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, CloudCommunications)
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
  def patch(body : CloudCommunications, request_configuration : RequestConfiguration? = nil) : Channel(CloudCommunications)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, CloudCommunications)
  end

  private def to_patch_request_information(body : CloudCommunications, request_configuration : RequestConfiguration?) : RequestInfo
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
    CommunicationsRequestBuilder.new(raw_url, @request_adapter)
  end
end
