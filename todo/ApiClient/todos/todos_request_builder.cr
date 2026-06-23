require "../../../../http/abstractions"
require "../../../../http/auth_provider"

include OpenapiCr::Http

class TodosRequestBuilder
  def [](requestAdapter : String) : todoIdItemRequestBuilder
    todoIdItemRequestBuilder.new(
      @path_parameters.merge({"requestAdapter" => requestAdapter}),
      @request_adapter
    )
  end
  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end
  def Get(request_configuration : RequestConfiguration? = nil) : Channel(object)
    request_info = to_Get_request_information(request_configuration)
    @request_adapter.send(request_info, object)
  end

  private def to_Get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    RequestInfo.new(
      http_method: "GET",
      url_template: "{+baseurl}Get",
      path_parameters: @path_parameters
    )
  end
  def Post(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_Post_request_information(request_configuration)
    @request_adapter.send(request_info, Nil)
  end

  private def to_Post_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    RequestInfo.new(
      http_method: "POST",
      url_template: "{+baseurl}Post",
      path_parameters: @path_parameters
    )
  end
end
