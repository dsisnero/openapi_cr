require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./../deviceManagement/reports/exportJobs/export_jobs_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetcachedreport/microsoft_graph_get_cached_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetcompliancepolicynoncompliancereport/microsoft_graph_get_compliance_policy_non_compliance_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetcompliancepolicynoncompliancesummaryreport/microsoft_graph_get_compliance_policy_non_compliance_summary_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetcompliancesettingnoncompliancereport/microsoft_graph_get_compliance_setting_non_compliance_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetconfigurationpolicynoncompliancereport/microsoft_graph_get_configuration_policy_non_compliance_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetconfigurationpolicynoncompliancesummaryreport/microsoft_graph_get_configuration_policy_non_compliance_summary_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetconfigurationsettingnoncompliancereport/microsoft_graph_get_configuration_setting_non_compliance_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetdevicemanagementintentpersettingcontributingprofiles/microsoft_graph_get_device_management_intent_per_setting_contributing_profiles_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetdevicemanagementintentsettingsreport/microsoft_graph_get_device_management_intent_settings_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetdevicenoncompliancereport/microsoft_graph_get_device_non_compliance_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetdeviceswithoutcompliancepolicyreport/microsoft_graph_get_devices_without_compliance_policy_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGethistoricalreport/microsoft_graph_get_historical_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetnoncompliantdevicesandsettingsreport/microsoft_graph_get_noncompliant_devices_and_settings_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetpolicynoncompliancemetadata/microsoft_graph_get_policy_non_compliance_metadata_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetpolicynoncompliancereport/microsoft_graph_get_policy_non_compliance_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetpolicynoncompliancesummaryreport/microsoft_graph_get_policy_non_compliance_summary_report_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetreportfilters/microsoft_graph_get_report_filters_request_builder"
require "./../deviceManagement/reports/microsoftGraphGetsettingnoncompliancereport/microsoft_graph_get_setting_non_compliance_report_request_builder"


class ReportsRequestBuilder < BaseRequestBuilder
  def daily_print_usage_by_printer
    DailyPrintUsageByPrinterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def daily_print_usage_by_user
    DailyPrintUsageByUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_device_configuration_device_activity
    MicrosoftGraphDeviceConfigurationDeviceActivityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_device_configuration_user_activity
    MicrosoftGraphDeviceConfigurationUserActivityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_office365_activation_counts
    MicrosoftGraphGetOffice365ActivationCountsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_office365_activations_user_counts
    MicrosoftGraphGetOffice365ActivationsUserCountsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_office365_activations_user_detail
    MicrosoftGraphGetOffice365ActivationsUserDetailRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_managed_device_enrollment_failure_details
    MicrosoftGraphManagedDeviceEnrollmentFailureDetailsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_managed_device_enrollment_top_failures
    MicrosoftGraphManagedDeviceEnrollmentTopFailuresRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_date
    MicrosoftGraphWithDateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_groupid_with_groupid_with_groupid
    MicrosoftGraphWithGroupidWithGroupidWithGroupidRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_period
    MicrosoftGraphWithPeriodRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_printerid_with_printerid_with_printerid
    MicrosoftGraphWithPrinteridWithPrinteridWithPrinteridRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_skip_with_skip_with_skip_with_skip
    MicrosoftGraphWithSkipWithSkipWithSkipWithSkipRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_userid_with_userid_with_userid
    MicrosoftGraphWithUseridWithUseridWithUseridRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def monthly_print_usage_by_printer
    MonthlyPrintUsageByPrinterRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def monthly_print_usage_by_user
    MonthlyPrintUsageByUserRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def security
    SecurityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/reports{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ReportRoot)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ReportRoot)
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
  def patch(body : ReportRoot, request_configuration : RequestConfiguration? = nil) : Channel(ReportRoot)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, ReportRoot)
  end

  private def to_patch_request_information(body : ReportRoot, request_configuration : RequestConfiguration?) : RequestInfo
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
