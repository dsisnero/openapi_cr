require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../../users/item/registeredDevices/item/microsoftGraphApproleassignment/microsoft_graph_app_role_assignment_request_builder"
require "./../../../../../users/item/registeredDevices/item/microsoftGraphEndpoint/microsoft_graph_endpoint_request_builder"
require "./../../../../../users/item/transitiveMemberOf/item/microsoftGraphServiceprincipal/microsoft_graph_service_principal_request_builder"
require "./../../../../../users/item/transitiveMemberOf/item/microsoftGraphUser/microsoft_graph_user_request_builder"
require "./../../../../../users/item/manager/Ref/ref_request_builder"


class DirectoryObjectIdItemRequestBuilder < BaseRequestBuilder
  def microsoft_graph_application
    MicrosoftGraphApplicationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_device
    MicrosoftGraphDeviceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_group
    MicrosoftGraphGroupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_org_contact
    MicrosoftGraphOrgContactRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_service_principal
    MicrosoftGraphServicePrincipalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_user
    MicrosoftGraphUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def ref
    RefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/directory/administrativeUnits/{administrativeUnit%2Did}/members/{directoryObject%2Did}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    DirectoryObjectIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
