require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

class BaseRequestBuilder
  getter path_parameters : Hash(String, String) = {} of String => String
  getter request_adapter : RequestAdapter
  def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)
  end
end # class BaseRequestBuilder
