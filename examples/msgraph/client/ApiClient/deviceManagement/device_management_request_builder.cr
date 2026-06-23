require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./applePushNotificationCertificate/apple_push_notification_certificate_request_builder"
require "./auditEvents/audit_events_request_builder"
require "./complianceManagementPartners/compliance_management_partners_request_builder"
require "./conditionalAccessSettings/conditional_access_settings_request_builder"
require "./detectedApps/detected_apps_request_builder"
require "./deviceCategories/device_categories_request_builder"
require "./deviceCompliancePolicies/device_compliance_policies_request_builder"
require "./deviceCompliancePolicyDeviceStateSummary/device_compliance_policy_device_state_summary_request_builder"
require "./deviceCompliancePolicySettingStateSummaries/device_compliance_policy_setting_state_summaries_request_builder"
require "./deviceConfigurationDeviceStateSummaries/device_configuration_device_state_summaries_request_builder"
require "./deviceConfigurations/device_configurations_request_builder"
require "./deviceEnrollmentConfigurations/device_enrollment_configurations_request_builder"
require "./deviceManagementPartners/device_management_partners_request_builder"
require "./exchangeConnectors/exchange_connectors_request_builder"
require "./importedWindowsAutopilotDeviceIdentities/imported_windows_autopilot_device_identities_request_builder"
require "./iosUpdateStatuses/ios_update_statuses_request_builder"
require "./managedDeviceOverview/managed_device_overview_request_builder"
require "./../users/item/managedDevices/managed_devices_request_builder"
require "./microsoftGraphWithdomainname/microsoft_graph_with_domainname_request_builder"
require "./microsoftGraphWithscope/microsoft_graph_with_scope_request_builder"
require "./mobileThreatDefenseConnectors/mobile_threat_defense_connectors_request_builder"
require "./notificationMessageTemplates/notification_message_templates_request_builder"
require "./remoteAssistancePartners/remote_assistance_partners_request_builder"
require "./../reports/reports_request_builder"
require "./resourceOperations/resource_operations_request_builder"
require "./../roleManagement/entitlementManagement/roleAssignments/role_assignments_request_builder"
require "./../roleManagement/entitlementManagement/roleDefinitions/role_definitions_request_builder"
require "./softwareUpdateStatusSummary/software_update_status_summary_request_builder"
require "./telecomExpenseManagementPartners/telecom_expense_management_partners_request_builder"
require "./termsAndConditions/item/acceptanceStatuses/item/termsAndConditions/terms_and_conditions_request_builder"
require "./troubleshootingEvents/troubleshooting_events_request_builder"
require "./windowsAutopilotDeviceIdentities/windows_autopilot_device_identities_request_builder"
require "./windowsInformationProtectionAppLearningSummaries/windows_information_protection_app_learning_summaries_request_builder"
require "./windowsInformationProtectionNetworkLearningSummaries/windows_information_protection_network_learning_summaries_request_builder"


class DeviceManagementRequestBuilder < BaseRequestBuilder
  def apple_push_notification_certificate
    ApplePushNotificationCertificateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def audit_events
    AuditEventsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def compliance_management_partners
    ComplianceManagementPartnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def conditional_access_settings
    ConditionalAccessSettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def detected_apps
    DetectedAppsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_categories
    DeviceCategoriesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_compliance_policies
    DeviceCompliancePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_compliance_policy_device_state_summary
    DeviceCompliancePolicyDeviceStateSummaryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_compliance_policy_setting_state_summaries
    DeviceCompliancePolicySettingStateSummariesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_configuration_device_state_summaries
    DeviceConfigurationDeviceStateSummariesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_configurations
    DeviceConfigurationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_enrollment_configurations
    DeviceEnrollmentConfigurationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_management_partners
    DeviceManagementPartnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def exchange_connectors
    ExchangeConnectorsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def imported_windows_autopilot_device_identities
    ImportedWindowsAutopilotDeviceIdentitiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def ios_update_statuses
    IosUpdateStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_device_overview
    ManagedDeviceOverviewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_devices
    ManagedDevicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_domainname
    MicrosoftGraphWithDomainnameRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_scope
    MicrosoftGraphWithScopeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def mobile_threat_defense_connectors
    MobileThreatDefenseConnectorsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def notification_message_templates
    NotificationMessageTemplatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def remote_assistance_partners
    RemoteAssistancePartnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def reports
    ReportsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def resource_operations
    ResourceOperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def role_assignments
    RoleAssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def role_definitions
    RoleDefinitionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def software_update_status_summary
    SoftwareUpdateStatusSummaryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def telecom_expense_management_partners
    TelecomExpenseManagementPartnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def terms_and_conditions
    TermsAndConditionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def troubleshooting_events
    TroubleshootingEventsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/deviceManagement{?%24expand,%24select}"
  def windows_autopilot_device_identities
    WindowsAutopilotDeviceIdentitiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def windows_information_protection_app_learning_summaries
    WindowsInformationProtectionAppLearningSummariesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def windows_information_protection_network_learning_summaries
    WindowsInformationProtectionNetworkLearningSummariesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(DeviceManagement)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, DeviceManagement)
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
  def patch(body : DeviceManagement, request_configuration : RequestConfiguration? = nil) : Channel(DeviceManagement)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, DeviceManagement)
  end

  private def to_patch_request_information(body : DeviceManagement, request_configuration : RequestConfiguration?) : RequestInfo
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
    DeviceManagementRequestBuilder.new(raw_url, @request_adapter)
  end
end
