require "../../../http/abstractions"
require "../../../http/auth_provider"

include OpenapiCr::Http
require "./todos/todos_request_builder"


class ApiClient
  getter Todos : TodosRequestBuilder
  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end
end
