require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../../../../../base_request_builder"


class ContentRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/onenote/notebooks/{notebook%2Did}/sectionGroups/{sectionGroup%2Did}/sections/{onenoteSection%2Did}/pages/{onenotePage%2Did}/content"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send_no_content(request_info)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "GET",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/octet-stream")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def put(body : Bytes, request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_put_request_information(body, request_configuration)
    @request_adapter.send_no_content(request_info)
  end

  private def to_put_request_information(body : Bytes, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "PUT",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Content-Type", "application/octet-stream")
    request_info.body = body.to_json.to_slice
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    ContentRequestBuilder.new(raw_url, @request_adapter)
  end
end
