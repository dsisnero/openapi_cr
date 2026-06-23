require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./bitlocker/bitlocker_request_builder"
require "./threatAssessmentRequests/threat_assessment_requests_request_builder"


class InformationProtectionRequestBuilder < BaseRequestBuilder
  def bitlocker
    BitlockerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def threat_assessment_requests
    ThreatAssessmentRequestsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/informationProtection{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(InformationProtection)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, InformationProtection)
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
  def patch(body : InformationProtection, request_configuration : RequestConfiguration? = nil) : Channel(InformationProtection)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, InformationProtection)
  end

  private def to_patch_request_information(body : InformationProtection, request_configuration : RequestConfiguration?) : RequestInfo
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
    InformationProtectionRequestBuilder.new(raw_url, @request_adapter)
  end
end
