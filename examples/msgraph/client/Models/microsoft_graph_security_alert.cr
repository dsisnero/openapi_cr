require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityAlert < Entity
  include Serde::Auto

  @[JSON::Field(key: "actorDisplayName")]
  property actor_display_name : String?
  @[JSON::Field(key: "alertWebUrl")]
  property alert_web_url : String?
  @[JSON::Field(key: "assignedTo")]
  property assigned_to : String?
  property category : String?
  property classification : AlertClassification?
  property comments : AlertComment?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "detectionSource")]
  property detection_source : DetectionSource?
  @[JSON::Field(key: "detectorId")]
  property detector_id : String?
  property determination : AlertDetermination?
  property evidence : AlertEvidence?
  @[JSON::Field(key: "firstActivityDateTime")]
  property first_activity_date_time : String?
  @[JSON::Field(key: "incidentId")]
  property incident_id : String?
  @[JSON::Field(key: "incidentWebUrl")]
  property incident_web_url : String?
  @[JSON::Field(key: "lastActivityDateTime")]
  property last_activity_date_time : String?
  @[JSON::Field(key: "lastUpdateDateTime")]
  property last_update_date_time : String?
  @[JSON::Field(key: "mitreTechniques")]
  property mitre_techniques : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "providerAlertId")]
  property provider_alert_id : String?
  @[JSON::Field(key: "recommendedActions")]
  property recommended_actions : String?
  @[JSON::Field(key: "resolvedDateTime")]
  property resolved_date_time : String?
  @[JSON::Field(key: "serviceSource")]
  property service_source : ServiceSource?
  property severity : AlertSeverity?
  property status : AlertStatus?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  @[JSON::Field(key: "threatDisplayName")]
  property threat_display_name : String?
  @[JSON::Field(key: "threatFamilyName")]
  property threat_family_name : String?
  property title : String?
end
