require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../deviceAppManagement/managedEBooks/item/assignments/item/managed_e_book_assignment_id_item_request_builder"


class AssignmentsRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_additional_access
    MicrosoftGraphAdditionalAccessRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_accesspackageid_with_accesspackageid
    MicrosoftGraphWithAccesspackageidWithAccesspackageidRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_on
    MicrosoftGraphWithOnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance/entitlementManagement/assignments{?%24expand,%24orderby,%24select}"
  def [](accessPackageAssignment_id : String) : AccessPackageAssignmentIdItemRequestBuilder
    AccessPackageAssignmentIdItemRequestBuilder.new(
      @path_parameters.merge({"accessPackageAssignment_id" => accessPackageAssignment_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(AccessPackageAssignmentCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, AccessPackageAssignmentCollectionResponse)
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
  def post(body : AccessPackageAssignment, request_configuration : RequestConfiguration? = nil) : Channel(AccessPackageAssignment)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, AccessPackageAssignment)
  end

  private def to_post_request_information(body : AccessPackageAssignment, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "POST",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Content-Type", "application/json")
    request_info.body = body.to_json.to_slice
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    AssignmentsRequestBuilder.new(raw_url, @request_adapter)
  end
end
