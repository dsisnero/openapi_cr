require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../users/item/registeredDevices/item/microsoftGraphApproleassignment/microsoft_graph_app_role_assignment_request_builder"
require "./../../../users/item/registeredDevices/item/microsoftGraphEndpoint/microsoft_graph_endpoint_request_builder"
require "./../../../users/item/transitiveMemberOf/item/microsoftGraphServiceprincipal/microsoft_graph_service_principal_request_builder"
require "./../../../users/item/transitiveMemberOf/item/microsoftGraphUser/microsoft_graph_user_request_builder"
require "./../../../users/item/manager/Ref/ref_request_builder"
require "./../../../users/item/transitiveMemberOf/item/directory_object_id_item_request_builder"


class OwnersRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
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
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/owners{?%24expand,%24orderby,%24select}"
  def [](directoryObject_id : String) : DirectoryObjectIdItemRequestBuilder
    DirectoryObjectIdItemRequestBuilder.new(
      @path_parameters.merge({"directoryObject_id" => directoryObject_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(DirectoryObjectCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, DirectoryObjectCollectionResponse)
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
    OwnersRequestBuilder.new(raw_url, @request_adapter)
  end
end
