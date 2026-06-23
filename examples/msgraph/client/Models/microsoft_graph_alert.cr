require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlert < Entity
  include Serde::Auto

  @[JSON::Field(key: "activityGroupName")]
  property activity_group_name : String?
  @[JSON::Field(key: "alertDetections")]
  property alert_detections : AlertDetection?
  @[JSON::Field(key: "assignedTo")]
  property assigned_to : String?
  @[JSON::Field(key: "azureSubscriptionId")]
  property azure_subscription_id : String?
  @[JSON::Field(key: "azureTenantId")]
  property azure_tenant_id : String?
  property category : String?
  @[JSON::Field(key: "closedDateTime")]
  property closed_date_time : String?
  @[JSON::Field(key: "cloudAppStates")]
  property cloud_app_states : CloudAppSecurityState?
  property comments : Array(String)?
  property confidence : Int32?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "detectionIds")]
  property detection_ids : Array(String)?
  @[JSON::Field(key: "eventDateTime")]
  property event_date_time : String?
  property feedback : AlertFeedback?
  @[JSON::Field(key: "fileStates")]
  property file_states : FileSecurityState?
  @[JSON::Field(key: "historyStates")]
  property history_states : AlertHistoryState?
  @[JSON::Field(key: "hostStates")]
  property host_states : HostSecurityState?
  @[JSON::Field(key: "incidentIds")]
  property incident_ids : Array(String)?
  @[JSON::Field(key: "investigationSecurityStates")]
  property investigation_security_states : InvestigationSecurityState?
  @[JSON::Field(key: "lastEventDateTime")]
  property last_event_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "malwareStates")]
  property malware_states : MalwareState?
  @[JSON::Field(key: "messageSecurityStates")]
  property message_security_states : MessageSecurityState?
  @[JSON::Field(key: "networkConnections")]
  property network_connections : NetworkConnection?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property processes : Process?
  @[JSON::Field(key: "recommendedActions")]
  property recommended_actions : Array(String)?
  @[JSON::Field(key: "registryKeyStates")]
  property registry_key_states : RegistryKeyState?
  @[JSON::Field(key: "securityResources")]
  property security_resources : SecurityResource?
  property severity : AlertSeverity?
  @[JSON::Field(key: "sourceMaterials")]
  property source_materials : Array(String)?
  property status : AlertStatus?
  property tags : Array(String)?
  property title : String?
  property triggers : AlertTrigger?
  @[JSON::Field(key: "uriClickSecurityStates")]
  property uri_click_security_states : UriClickSecurityState?
  @[JSON::Field(key: "userStates")]
  property user_states : UserSecurityState?
  @[JSON::Field(key: "vendorInformation")]
  property vendor_information : SecurityVendorInformation?
  @[JSON::Field(key: "vulnerabilityStates")]
  property vulnerability_states : VulnerabilityState?
end
