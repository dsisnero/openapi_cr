require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityIncident < Entity
  include Serde::Auto

  property alerts : Array(JSON::Any)?
  @[JSON::Field(key: "assignedTo")]
  property assigned_to : String?
  property classification : AlertClassification?
  property comments : AlertComment?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "customTags")]
  property custom_tags : Array(String)?
  property determination : AlertDetermination?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "incidentWebUrl")]
  property incident_web_url : String?
  @[JSON::Field(key: "lastUpdateDateTime")]
  property last_update_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "redirectIncidentId")]
  property redirect_incident_id : String?
  property severity : AlertSeverity?
  property status : IncidentStatus?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
