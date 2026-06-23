require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSimulation < Entity
  include Serde::Auto

  @[JSON::Field(key: "attackTechnique")]
  property attack_technique : SimulationAttackTechnique?
  @[JSON::Field(key: "attackType")]
  property attack_type : SimulationAttackType?
  @[JSON::Field(key: "automationId")]
  property automation_id : String?
  @[JSON::Field(key: "completionDateTime")]
  property completion_date_time : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : EmailIdentity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isAutomated")]
  property is_automated : Bool?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : EmailIdentity?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "launchDateTime")]
  property launch_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "payloadDeliveryPlatform")]
  property payload_delivery_platform : PayloadDeliveryPlatform?
  property report : SimulationReport?
  property status : SimulationStatus?
end
