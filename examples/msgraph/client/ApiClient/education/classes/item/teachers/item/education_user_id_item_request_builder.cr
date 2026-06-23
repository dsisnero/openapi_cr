require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../../users/item/manager/Ref/ref_request_builder"


class EducationUserIdItemRequestBuilder < BaseRequestBuilder
  def ref
    RefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/education/classes/{educationClass%2Did}/teachers/{educationUser%2Did}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    EducationUserIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
