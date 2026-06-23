require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagement < Entity
  include Serde::Auto

  @[JSON::Field(key: "applePushNotificationCertificate")]
  property apple_push_notification_certificate : ApplePushNotificationCertificate?
  @[JSON::Field(key: "auditEvents")]
  property audit_events : Array(JSON::Any)?
  @[JSON::Field(key: "complianceManagementPartners")]
  property compliance_management_partners : Array(JSON::Any)?
  @[JSON::Field(key: "conditionalAccessSettings")]
  property conditional_access_settings : OnPremisesConditionalAccessSettings?
  @[JSON::Field(key: "detectedApps")]
  property detected_apps : Array(JSON::Any)?
  @[JSON::Field(key: "deviceCategories")]
  property device_categories : Array(JSON::Any)?
  @[JSON::Field(key: "deviceCompliancePolicies")]
  property device_compliance_policies : Array(JSON::Any)?
  @[JSON::Field(key: "deviceCompliancePolicyDeviceStateSummary")]
  property device_compliance_policy_device_state_summary : DeviceCompliancePolicyDeviceStateSummary?
  @[JSON::Field(key: "deviceCompliancePolicySettingStateSummaries")]
  property device_compliance_policy_setting_state_summaries : Array(JSON::Any)?
  @[JSON::Field(key: "deviceConfigurationDeviceStateSummaries")]
  property device_configuration_device_state_summaries : DeviceConfigurationDeviceStateSummary?
  @[JSON::Field(key: "deviceConfigurations")]
  property device_configurations : Array(JSON::Any)?
  @[JSON::Field(key: "deviceEnrollmentConfigurations")]
  property device_enrollment_configurations : Array(JSON::Any)?
  @[JSON::Field(key: "deviceManagementPartners")]
  property device_management_partners : Array(JSON::Any)?
  @[JSON::Field(key: "exchangeConnectors")]
  property exchange_connectors : Array(JSON::Any)?
  @[JSON::Field(key: "importedWindowsAutopilotDeviceIdentities")]
  property imported_windows_autopilot_device_identities : Array(JSON::Any)?
  @[JSON::Field(key: "intuneAccountId")]
  property intune_account_id : String?
  @[JSON::Field(key: "intuneBrand")]
  property intune_brand : IntuneBrand?
  @[JSON::Field(key: "iosUpdateStatuses")]
  property ios_update_statuses : Array(JSON::Any)?
  @[JSON::Field(key: "managedDeviceOverview")]
  property managed_device_overview : ManagedDeviceOverview?
  @[JSON::Field(key: "managedDevices")]
  property managed_devices : Array(JSON::Any)?
  @[JSON::Field(key: "mobileThreatDefenseConnectors")]
  property mobile_threat_defense_connectors : Array(JSON::Any)?
  @[JSON::Field(key: "notificationMessageTemplates")]
  property notification_message_templates : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "remoteAssistancePartners")]
  property remote_assistance_partners : Array(JSON::Any)?
  property reports : DeviceManagementReports?
  @[JSON::Field(key: "resourceOperations")]
  property resource_operations : Array(JSON::Any)?
  @[JSON::Field(key: "roleAssignments")]
  property role_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "roleDefinitions")]
  property role_definitions : Array(JSON::Any)?
  property settings : DeviceManagementSettings?
  @[JSON::Field(key: "softwareUpdateStatusSummary")]
  property software_update_status_summary : SoftwareUpdateStatusSummary?
  @[JSON::Field(key: "subscriptionState")]
  property subscription_state : DeviceManagementSubscriptionState?
  @[JSON::Field(key: "telecomExpenseManagementPartners")]
  property telecom_expense_management_partners : Array(JSON::Any)?
  @[JSON::Field(key: "termsAndConditions")]
  property terms_and_conditions : Array(JSON::Any)?
  @[JSON::Field(key: "troubleshootingEvents")]
  property troubleshooting_events : Array(JSON::Any)?
  @[JSON::Field(key: "windowsAutopilotDeviceIdentities")]
  property windows_autopilot_device_identities : Array(JSON::Any)?
  @[JSON::Field(key: "windowsInformationProtectionAppLearningSummaries")]
  property windows_information_protection_app_learning_summaries : Array(JSON::Any)?
  @[JSON::Field(key: "windowsInformationProtectionNetworkLearningSummaries")]
  property windows_information_protection_network_learning_summaries : Array(JSON::Any)?
end
