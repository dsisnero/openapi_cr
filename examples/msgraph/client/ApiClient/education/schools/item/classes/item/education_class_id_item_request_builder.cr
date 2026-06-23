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
require "./../../../../users/item/schools/schools_request_builder"
require "./../../../../classes/item/teachers/teachers_request_builder"


class EducationClassIdItemRequestBuilder < BaseRequestBuilder
  def ref
    RefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/education/schools/{educationSchool%2Did}/classes/{educationClass%2Did}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    EducationClassIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
