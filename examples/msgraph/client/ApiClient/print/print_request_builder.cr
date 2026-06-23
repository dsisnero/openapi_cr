require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./printers/item/connectors/connectors_request_builder"
require "./../users/item/onenote/operations/operations_request_builder"
require "./printers/printers_request_builder"
require "./../solutions/bookingBusinesses/item/services/services_request_builder"
require "./../shares/shares_request_builder"
require "./taskDefinitions/task_definitions_request_builder"


class PrintRequestBuilder < BaseRequestBuilder
  def connectors
    ConnectorsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def printers
    PrintersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def services
    ServicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def shares
    SharesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def task_definitions
    TaskDefinitionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/print{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Print)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Print)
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
  def patch(body : Print, request_configuration : RequestConfiguration? = nil) : Channel(Print)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Print)
  end

  private def to_patch_request_information(body : Print, request_configuration : RequestConfiguration?) : RequestInfo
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
    PrintRequestBuilder.new(raw_url, @request_adapter)
  end
end
