require "../../../../../http/abstractions"
require "../../../../../http/auth_provider"

include OpenapiCr::Http

class todoIdItemRequestBuilder
  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end
  def Delete(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_Delete_request_information(request_configuration)
    @request_adapter.send(request_info, Nil)
  end

  private def to_Delete_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    RequestInfo.new(
      http_method: "DELETE",
      url_template: "{+baseurl}Delete",
      path_parameters: @path_parameters
    )
  end
  def Get(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_Get_request_information(request_configuration)
    @request_adapter.send(request_info, Nil)
  end

  private def to_Get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    RequestInfo.new(
      http_method: "GET",
      url_template: "{+baseurl}Get",
      path_parameters: @path_parameters
    )
  end
end
