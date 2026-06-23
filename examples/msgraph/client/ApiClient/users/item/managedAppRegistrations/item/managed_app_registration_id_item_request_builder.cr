require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../deviceAppManagement/managedAppRegistrations/item/appliedPolicies/applied_policies_request_builder"
require "./../../../../deviceAppManagement/managedAppRegistrations/item/intendedPolicies/intended_policies_request_builder"
require "./../../onenote/operations/operations_request_builder"


class ManagedAppRegistrationIdItemRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/users/{user%2Did}/managedAppRegistrations/{managedAppRegistration%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ManagedAppRegistration)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ManagedAppRegistration)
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
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    ManagedAppRegistrationIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
