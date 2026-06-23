require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./accessPackageAssignmentApprovals/access_package_assignment_approvals_request_builder"
require "./catalogs/item/accessPackages/access_packages_request_builder"
require "./catalogs/item/accessPackages/item/assignmentPolicies/assignment_policies_request_builder"
require "./assignmentRequests/assignment_requests_request_builder"
require "./assignments/assignments_request_builder"
require "./catalogs/catalogs_request_builder"
require "./connectedOrganizations/connected_organizations_request_builder"
require "./../../users/item/settings/settings_request_builder"


class EntitlementManagementRequestBuilder < BaseRequestBuilder
  def access_package_assignment_approvals
    AccessPackageAssignmentApprovalsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def access_packages
    AccessPackagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def assignment_policies
    AssignmentPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def assignment_requests
    AssignmentRequestsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def assignments
    AssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def catalogs
    CatalogsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def connected_organizations
    ConnectedOrganizationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def settings
    SettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance/entitlementManagement{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def delete(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_delete_request_information(request_configuration)
    @request_adapter.send_no_content(request_info)
  end

  private def to_delete_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "DELETE",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EntitlementManagement)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EntitlementManagement)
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
  def patch(body : EntitlementManagement, request_configuration : RequestConfiguration? = nil) : Channel(EntitlementManagement)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, EntitlementManagement)
  end

  private def to_patch_request_information(body : EntitlementManagement, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "PATCH",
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
    EntitlementManagementRequestBuilder.new(raw_url, @request_adapter)
  end
end
