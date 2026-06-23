require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./exportJobs/export_jobs_request_builder"
require "./microsoftGraphGetcachedreport/microsoft_graph_get_cached_report_request_builder"
require "./microsoftGraphGetcompliancepolicynoncompliancereport/microsoft_graph_get_compliance_policy_non_compliance_report_request_builder"
require "./microsoftGraphGetcompliancepolicynoncompliancesummaryreport/microsoft_graph_get_compliance_policy_non_compliance_summary_report_request_builder"
require "./microsoftGraphGetcompliancesettingnoncompliancereport/microsoft_graph_get_compliance_setting_non_compliance_report_request_builder"
require "./microsoftGraphGetconfigurationpolicynoncompliancereport/microsoft_graph_get_configuration_policy_non_compliance_report_request_builder"
require "./microsoftGraphGetconfigurationpolicynoncompliancesummaryreport/microsoft_graph_get_configuration_policy_non_compliance_summary_report_request_builder"
require "./microsoftGraphGetconfigurationsettingnoncompliancereport/microsoft_graph_get_configuration_setting_non_compliance_report_request_builder"
require "./microsoftGraphGetdevicemanagementintentpersettingcontributingprofiles/microsoft_graph_get_device_management_intent_per_setting_contributing_profiles_request_builder"
require "./microsoftGraphGetdevicemanagementintentsettingsreport/microsoft_graph_get_device_management_intent_settings_report_request_builder"
require "./microsoftGraphGetdevicenoncompliancereport/microsoft_graph_get_device_non_compliance_report_request_builder"
require "./microsoftGraphGetdeviceswithoutcompliancepolicyreport/microsoft_graph_get_devices_without_compliance_policy_report_request_builder"
require "./microsoftGraphGethistoricalreport/microsoft_graph_get_historical_report_request_builder"
require "./microsoftGraphGetnoncompliantdevicesandsettingsreport/microsoft_graph_get_noncompliant_devices_and_settings_report_request_builder"
require "./microsoftGraphGetpolicynoncompliancemetadata/microsoft_graph_get_policy_non_compliance_metadata_request_builder"
require "./microsoftGraphGetpolicynoncompliancereport/microsoft_graph_get_policy_non_compliance_report_request_builder"
require "./microsoftGraphGetpolicynoncompliancesummaryreport/microsoft_graph_get_policy_non_compliance_summary_report_request_builder"
require "./microsoftGraphGetreportfilters/microsoft_graph_get_report_filters_request_builder"
require "./microsoftGraphGetsettingnoncompliancereport/microsoft_graph_get_setting_non_compliance_report_request_builder"


class ReportsRequestBuilder < BaseRequestBuilder
  def export_jobs
    ExportJobsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_cached_report
    MicrosoftGraphGetCachedReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_compliance_policy_non_compliance_report
    MicrosoftGraphGetCompliancePolicyNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_compliance_policy_non_compliance_summary_report
    MicrosoftGraphGetCompliancePolicyNonComplianceSummaryReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_compliance_setting_non_compliance_report
    MicrosoftGraphGetComplianceSettingNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_configuration_policy_non_compliance_report
    MicrosoftGraphGetConfigurationPolicyNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_configuration_policy_non_compliance_summary_report
    MicrosoftGraphGetConfigurationPolicyNonComplianceSummaryReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_configuration_setting_non_compliance_report
    MicrosoftGraphGetConfigurationSettingNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_device_management_intent_per_setting_contributing_profiles
    MicrosoftGraphGetDeviceManagementIntentPerSettingContributingProfilesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_device_management_intent_settings_report
    MicrosoftGraphGetDeviceManagementIntentSettingsReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_device_non_compliance_report
    MicrosoftGraphGetDeviceNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_devices_without_compliance_policy_report
    MicrosoftGraphGetDevicesWithoutCompliancePolicyReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_historical_report
    MicrosoftGraphGetHistoricalReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_noncompliant_devices_and_settings_report
    MicrosoftGraphGetNoncompliantDevicesAndSettingsReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_policy_non_compliance_metadata
    MicrosoftGraphGetPolicyNonComplianceMetadataRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_policy_non_compliance_report
    MicrosoftGraphGetPolicyNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_policy_non_compliance_summary_report
    MicrosoftGraphGetPolicyNonComplianceSummaryReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_report_filters
    MicrosoftGraphGetReportFiltersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_setting_non_compliance_report
    MicrosoftGraphGetSettingNonComplianceReportRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceManagement/reports{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(DeviceManagementReports)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, DeviceManagementReports)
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
  def patch(body : DeviceManagementReports, request_configuration : RequestConfiguration? = nil) : Channel(DeviceManagementReports)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, DeviceManagementReports)
  end

  private def to_patch_request_information(body : DeviceManagementReports, request_configuration : RequestConfiguration?) : RequestInfo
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
    ReportsRequestBuilder.new(raw_url, @request_adapter)
  end
end
