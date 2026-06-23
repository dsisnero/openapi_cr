require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./assignmentCategories/assignment_categories_request_builder"
require "./assignmentDefaults/assignment_defaults_request_builder"
require "./assignmentSettings/assignment_settings_request_builder"
require "./../../../identityGovernance/entitlementManagement/assignments/assignments_request_builder"
require "./../../../users/item/joinedTeams/item/group/group_request_builder"
require "./../../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./../../users/item/schools/schools_request_builder"
require "./teachers/teachers_request_builder"


class EducationClassIdItemRequestBuilder < BaseRequestBuilder
  def assignment_categories
    AssignmentCategoriesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def assignment_defaults
    AssignmentDefaultsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def assignment_settings
    AssignmentSettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def assignments
    AssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def group
    GroupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def members
    MembersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def schools
    SchoolsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def teachers
    TeachersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/education/classes/{educationClass%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EducationClass)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EducationClass)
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
  def patch(body : EducationClass, request_configuration : RequestConfiguration? = nil) : Channel(EducationClass)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, EducationClass)
  end

  private def to_patch_request_information(body : EducationClass, request_configuration : RequestConfiguration?) : RequestInfo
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
    EducationClassIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
