require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./../../../identityGovernance/entitlementManagement/assignments/assignments_request_builder"
require "./../../deviceConfigurations/item/deviceSettingStateSummaries/device_setting_state_summaries_request_builder"
require "./../../deviceConfigurations/item/deviceStatusOverview/device_status_overview_request_builder"
require "./../../deviceConfigurations/item/deviceStatuses/device_statuses_request_builder"
require "./../../deviceEnrollmentConfigurations/item/microsoftGraphAssign/microsoft_graph_assign_request_builder"
require "./microsoftGraphScheduleactionsforrules/microsoft_graph_schedule_actions_for_rules_request_builder"
require "./scheduledActionsForRule/scheduled_actions_for_rule_request_builder"
require "./../../deviceConfigurations/item/userStatusOverview/user_status_overview_request_builder"
require "./../../deviceConfigurations/item/userStatuses/user_statuses_request_builder"


class DeviceCompliancePolicyIdItemRequestBuilder < BaseRequestBuilder
  def assignments
    AssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_setting_state_summaries
    DeviceSettingStateSummariesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_status_overview
    DeviceStatusOverviewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_statuses
    DeviceStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_assign
    MicrosoftGraphAssignRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_schedule_actions_for_rules
    MicrosoftGraphScheduleActionsForRulesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def scheduled_actions_for_rule
    ScheduledActionsForRuleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceManagement/deviceCompliancePolicies/{deviceCompliancePolicy%2Did}{?%24expand,%24select}"
  def user_status_overview
    UserStatusOverviewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def user_statuses
    UserStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(DeviceCompliancePolicy)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, DeviceCompliancePolicy)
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
  def patch(body : DeviceCompliancePolicy, request_configuration : RequestConfiguration? = nil) : Channel(DeviceCompliancePolicy)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, DeviceCompliancePolicy)
  end

  private def to_patch_request_information(body : DeviceCompliancePolicy, request_configuration : RequestConfiguration?) : RequestInfo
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
    DeviceCompliancePolicyIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
