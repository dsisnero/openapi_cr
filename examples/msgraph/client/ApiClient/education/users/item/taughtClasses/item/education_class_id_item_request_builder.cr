require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../classes/item/assignmentCategories/assignment_categories_request_builder"
require "./../../../../classes/item/assignmentDefaults/assignment_defaults_request_builder"
require "./../../../../classes/item/assignmentSettings/assignment_settings_request_builder"
require "./../../../../../identityGovernance/entitlementManagement/assignments/assignments_request_builder"
require "./../../../../../users/item/joinedTeams/item/group/group_request_builder"
require "./../../../../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./../../schools/schools_request_builder"
require "./../../../../classes/item/teachers/teachers_request_builder"


class EducationClassIdItemRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/education/users/{educationUser%2Did}/taughtClasses/{educationClass%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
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
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    EducationClassIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
