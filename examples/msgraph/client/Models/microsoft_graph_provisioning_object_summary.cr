require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisioningObjectSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "activityDateTime")]
  property activity_date_time : String?
  @[JSON::Field(key: "changeId")]
  property change_id : String?
  @[JSON::Field(key: "cycleId")]
  property cycle_id : String?
  @[JSON::Field(key: "durationInMilliseconds")]
  property duration_in_milliseconds : Int32?
  @[JSON::Field(key: "initiatedBy")]
  property initiated_by : Initiator?
  @[JSON::Field(key: "jobId")]
  property job_id : String?
  @[JSON::Field(key: "modifiedProperties")]
  property modified_properties : ModifiedProperty?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "provisioningAction")]
  property provisioning_action : ProvisioningAction?
  @[JSON::Field(key: "provisioningStatusInfo")]
  property provisioning_status_info : ProvisioningStatusInfo?
  @[JSON::Field(key: "provisioningSteps")]
  property provisioning_steps : ProvisioningStep?
  @[JSON::Field(key: "servicePrincipal")]
  property service_principal : ProvisioningServicePrincipal?
  @[JSON::Field(key: "sourceIdentity")]
  property source_identity : ProvisionedIdentity?
  @[JSON::Field(key: "sourceSystem")]
  property source_system : ProvisioningSystem?
  @[JSON::Field(key: "targetIdentity")]
  property target_identity : ProvisionedIdentity?
  @[JSON::Field(key: "targetSystem")]
  property target_system : ProvisioningSystem?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
