require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./../../../../../../users/item/registeredDevices/item/microsoftGraphApproleassignment/microsoft_graph_app_role_assignment_request_builder"
require "./../../../../../../users/item/registeredDevices/item/microsoftGraphEndpoint/microsoft_graph_endpoint_request_builder"
require "./../../../../../../users/item/transitiveMemberOf/item/microsoftGraphServiceprincipal/microsoft_graph_service_principal_request_builder"
require "./../../../../../../users/item/transitiveMemberOf/item/microsoftGraphUser/microsoft_graph_user_request_builder"
require "./../../../../../../users/item/manager/Ref/ref_request_builder"


class DirectoryObjectIdItemRequestBuilder < BaseRequestBuilder
  def ref
    RefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance/entitlementManagement/connectedOrganizations/{connectedOrganization%2Did}/externalSponsors/{directoryObject%2Did}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    DirectoryObjectIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
